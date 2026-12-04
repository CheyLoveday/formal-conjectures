"""Check a strict Hall cut and a matched, time-feasible relaxed hazard after the genuine seed."""
from collections import Counter, defaultdict
from itertools import combinations
import json


SEAM = 64
HAZARD = [44,48,46,48,50,51,43,45,38,35,46,50,53,55,47,38,37,51,45,40,45,42,51,47,
          47,49,68,55,49,70,51,51,53,92,37,53,95,43,47,51,57,109,5]
CUT = [44,46,46,48,50]


def positive(word, s):
    return [(i,j) for (i,u),(j,v) in combinations(enumerate(word,1),2)
            if u>0 and v>0 and u+v==s]


def exact(word):
    return sum(u+v==word[-1] for u,v in combinations(word,2))


def genuine(n):
    w=[0]
    while len(w)<n:
        w.append(exact(w))
    return w


def menus(word):
    c=Counter(word[:SEAM])
    low,high={},{}
    rows=[]
    for i in range(SEAM,len(word)-1):
        p=word[i]
        low.setdefault(p,len(positive(word[:SEAM],p)))
        high.setdefault(p,len(positive(word[:-1],p)))
        c[p]+=1
        f=2*c[p]+low[p]
        l=2*c[p]+high[p]
        eligible=[j+1 for j in range(SEAM+1,len(word)-1) if f<=word[j]<=l]
        if i==len(word)-2:
            eligible=[len(word)] if f<=word[-1]<=l else []
        rows.append({"parent_position":i+1,"parent":p,"rank":c[p],"interval":[f,l],"eligible":eligible})
    return rows


def cut():
    word=genuine(SEAM)+CUT
    assert exact(word[:SEAM])==word[SEAM] and exact(word[:-1])==word[-1]
    rows=menus(word)
    assert [r["eligible"] for r in rows]==[[68],[66,67,68],[68],[69]]
    # Both 46 departures can be assigned in increasing order to labels 46,48.
    assert word[66]==46 and word[67]==48
    deletions={65:[(66,67),(67,68),(68,69)],67:[(65,68),(66,67),(68,69)]}
    for drop,pairs in deletions.items():
        assert sorted(i for i,j in pairs)==[i for i in range(65,69) if i!=drop]
        assert len(set(j for i,j in pairs))==len(pairs)
        assert all(j in rows[i-65]["eligible"] for i,j in pairs)
    return {"child_values":CUT,"menus":rows,"conflicting_parents":[65,67],"deletion_assignments":deletions}


def hazard():
    word=genuine(SEAM)+HAZARD
    assert word[SEAM]==exact(word[:SEAM]) and set((5,9)).isdisjoint(word[:-1])
    assert exact(word[:-2])==109 and exact(word[:-1])==5 and max(word[:-2])<109
    rows=menus(word)
    assert all(r["parent_position"]+1 in r["eligible"] for r in rows)
    previous={}; deficit=defaultdict(int); charged=set(); all_assigned=[]; errors=[]
    for i,p in enumerate(word[:-1],1):
        if p==0:
            continue
        prefix=word[:i]
        true=exact(prefix)
        assigned=word[i]
        lost=true-assigned
        assert lost>=deficit[p]
        deficit[p]=lost
        if p not in previous:
            assert true==assigned
        elif i>SEAM:
            assert assigned>=previous[p][1]+2
        if i>SEAM:
            oldpos,oldchild=previous.get(p,(0,0))
            if oldpos<=SEAM:
                left=SEAM
                oldchild=2*word[:SEAM].count(p)+len(positive(word[:SEAM],p))
            else:
                left=oldpos
            demand=assigned-oldchild-2
            born=[ij for ij in positive(prefix,p) if ij[1]>left]
            assert 0<=demand<=len(born)
            selected=born[:demand]
            assert not charged.intersection(selected)
            charged.update(selected)
            all_assigned.append([i,p,left,demand,len(born)])
            if true!=assigned:
                errors.append([i,p,assigned,true,lost])
        previous[p]=(i,assigned)
    actual=genuine(len(word))
    assert actual[-1]!=5 and Counter(actual)!=Counter(word)
    first=errors[0][0];assert actual[:first]==word[:first]
    # Re-weigh the first omission against finite prefix positions and preserve exact unpaid pairs.
    _,p,left,demand,_=next(row for row in all_assigned if row[0]==first)
    unpaid=[ij for ij in positive(word[:first],p) if ij[1]>left][demand:]
    return {"post64":HAZARD,"length":len(word),"actual_last":actual[-1],"target_pairs":positive(word[:-1],109),
            "target_pair_values":[[word[i-1],word[j-1]] for i,j in positive(word[:-1],109)],
            "first_inexact_departure":errors[0],"its_uncharged_new_pairs":unpaid,
            "inexact_departures":len(errors),"distinct_charged_position_pairs":len(charged),
            "child_position_matching":[[r["parent_position"],r["parent_position"]+1] for r in rows],
            "intervals_position_parent_left_demand_births":all_assigned}


if __name__=="__main__":
    print(json.dumps({"cut":cut(),"matched_hazard":hazard()},indent=2))
