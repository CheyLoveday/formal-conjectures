"""Challenge the two second-visit routes with exact positive and negative controls."""
from collections import Counter, defaultdict
from itertools import combinations
import json

from round1 import seed
from round2 import count


def test_history(h, first_s, s, must_be_exact, exceptional):
    c = Counter()
    rows = defaultdict(list)
    first_bad = None
    for i,x in enumerate(h[:-1],1):
        c[x] += 1
        want = count(c,x)
        got = h[i]
        rows[x].append((i,got,want))
        if got != want and first_bad is None:
            first_bad = [i,x,got,want]
        if i >= first_s-1:
            assert got == want
        if x in must_be_exact:
            assert got == want
    assert first_bad is not None and first_bad[0] < first_s-1
    assert any(got != want for _,got,want in rows[exceptional])
    visits = [i for i,x in enumerate(h,1) if x==s]
    assert len(visits)==2 and visits[0]==first_s and visits[-1]==len(h)-1
    pairs=[]
    for i in visits:
        indices = [j for j in range(i) if h[j]>0]
        positions = [(j+1,k+1) for j,k in combinations(indices,2) if h[j]+h[k]==s]
        assert len(positions) == count(Counter(h[:i]),s) - 2*len(pairs)-2
        pairs.append(positions)
    return {"suffix_from_incoming_parent":h[first_s-2:],
            "ordered_departures_on_excursion":{v:rows[v] for v in set(h[first_s-2:-1])},
            "first_s":first_s,"second_s":visits[-1],"positive_pairs_at_visits":pairs,
            "positive_pair_values_at_visits":[[(h[j-1],h[k-1]) for j,k in ps] for ps in pairs],
            "first_global_illegal_edge":first_bad}


def witness(r, first_child):
    b=seed(64)
    s=2*r+25
    z=s-(1 if first_child==2 else 5)
    H=s-55
    old=Counter(b)
    extra=Counter({H-1:s-2})
    if first_child==2:
        pump=16
        extra[16]=r-1-old[16]
        extra[z-4]=(z-4)//2
        extra[z-22]=1
    else:
        pump=15
        extra[15]=r+3-1-old[15]
        extra[z-4]=z//2
        extra[z-27]=1
        extra[s-1]=1
    assert min(extra.values())>=0
    h = b + sorted(extra.elements()) + [H,s,first_child,6,pump,z,s,5]
    assert h.count(0)==2 and all(v not in (5,9) for v in h[:-1])
    first=h.index(s)+1
    assert max(h[:first-1]) < s
    rep=test_history(h,first,s,{H,s,2,3,6,z},pump)
    assert [len(ps) for ps in rep["positive_pairs_at_visits"]]==([0,1] if first_child==2 else [1,1])
    assert all(sorted(pair)==[1,s-1] for ps in rep["positive_pair_values_at_visits"] for pair in ps)
    supplier_row=rep["ordered_departures_on_excursion"][pump]
    _,actual,demanded=supplier_row[-2]
    assert demanded==s-(7 if first_child==2 else 8) and actual!=demanded
    assert demanded not in h[:first-1]
    test=candidate_with_required(h[:first],demanded,s)
    assert test==(1 if first_child==2 else 3)
    rep.update(parameter=r,first_child=first_child,parent=s,
               previous_supplier_last_expected=demanded,positive_pairs_after_enforcing_missing_label=test)
    return rep


def candidate_with_required(prefix,required,s):
    """Add the missing forced label to measure its obstruction to the first visit."""
    values=[v for v in prefix+[required] if v>0]
    return sum(a+b==s for a,b in combinations(values,2))


def immediate_three(r):
    s=2*r+2
    H=s-55
    b=seed(64)
    extra=Counter({3:r-1-Counter(b)[3],s-1:1,H-1:s-2})
    h=b+sorted(extra.elements())+[H,s,3,s,5]
    assert max(h[:h.index(s)]) < s
    rep=test_history(h,h.index(s)+1,s,{H,s,2},3)
    assert [len(ps) for ps in rep["positive_pairs_at_visits"]]==[1,1]
    row=rep["ordered_departures_on_excursion"][3]
    assert row[-2][2]==s-2 and (s-2) not in h
    return {"s":s,"suffix":rep["suffix_from_incoming_parent"],"previous_3_last_expected":s-2,
            "positive_pairs_with_missing_label":candidate_with_required(h[:h.index(s)+1],s-2,s)}


def reflected_rows():
    b=seed(64)
    # All s in this panel are beyond both seed support and the small-label sums.
    for s in range(95,201):
        h=b+[s-2,s-4]
        assert sum(a+b==s for a,b in combinations(h,2) if a>0 and b>0)==4
    return {"s_values":[95,200],"number_of_cases":106,"minimum_with_both_reflected_labels":4}


if __name__=="__main__":
    records=[witness(r,c) for r in (65,70,100) for c in (2,3)]
    print(json.dumps({"second_visits":records,"immediate_three":immediate_three(80),
                      "stable_incoming_two_older_children":reflected_rows()},sort_keys=True,indent=2))
