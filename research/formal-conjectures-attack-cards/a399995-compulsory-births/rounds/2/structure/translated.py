"""Check the exact one-position supplier spectrum under a sparse return."""
from collections import Counter
from itertools import combinations
import json


def literal(xs, s, positive=False):
    return sum(x+y == s and (not positive or x*y > 0) for x, y in combinations(xs, 2))


def seed64():
    xs = [0]
    while len(xs)<64:
        xs.append(literal(xs, xs[-1]))
    return xs


def case(first, n):
    s = 181
    p = s - (1 if first == 2 else 5)
    copies = (s-2-n)//2
    seed = seed64()
    past = seed + [6]*(n-seed.count(6)-1) + [p-4]*copies
    if first == 3:
        past.append(s-1)
    anchor = past + [s,first,6]
    fixed = anchor + [p]
    assert literal(past+[s],s)==first and literal(past+[s,first],first)==6
    # The seed-to-filler edge is not assumed to be the source.
    assert past[len(seed)]==6 and literal(seed, seed[-1])==44
    c = Counter(fixed)
    assert literal(fixed, s, True)==1 and c[6]==n
    base = literal(fixed,p)
    assert base == s-n and c[p-4]==copies
    admissible = []
    exact_p=[]
    both=[]
    for x in range(1,max(s,p)+2):
        if x==s:    # another visit before the stipulated return
            continue
        payoff=c[p-x]
        cost=c[s-x] if x<s else 0
        word=anchor+[x,p]
        assert literal(word,p)==base+payoff
        assert literal(word+[s],s)==5+cost
        if not cost:
            admissible.append((x,payoff))
        if payoff==n:
            exact_p.append(x)
        if not cost and payoff>=n:
            both.append((x,base+payoff-s))
    assert exact_p==[p-6] and c[s-(p-6)]==1
    assert max(a for _,a in admissible)==copies
    assert both==([(4,copies-n)] if n<copies else [])
    return dict(first_child=first, supplier=p, target=s, free_label_for_exact_supplier=exact_p,
                cost_at_that_label=1, frozen_pair_count_at_supplier=base,
                required_increment=n, largest_safe_increment=copies,
                nonnegative_supplier_deficit_and_sparse_return=both,
                filler_copies_of_six=n-seed.count(6)-1, filler_high_label=p-4,
                filler_high_copies=copies, genuine_seed=64)


def genuine_control():
    word = seed64()
    while len(word)<216:
        word.append(literal(word, word[-1]))
    assert [i for i,v in enumerate(word[:215],1) if v==126]==[183,215]
    p,s=119,126
    assert word[207]==113 and word[213:215]==[p,s]
    fixed=word[:207]+word[208:214]
    baseline=literal(fixed,p)
    fits=[]
    for x in range(1,max(s,p)+2):
        if x!=s and literal(fixed+[x],p)==s:
            fits.append([x,literal(fixed+[x],s,True)-literal(fixed,s,True)])
    assert fits==[[14,1],[16,1],[39,3],[52,1],[113,3]]
    return dict(first=183,second=215,s=s,p=p,free_position=208,observed=113,
                baseline_supplier=baseline,baseline_return=literal(fixed,s,True),
                eligible_labels_and_costs=fits)


def main():
    print(json.dumps(dict(relaxed=[case(h,n) for h in (2,3) for n in (21,101)],
                          genuine=genuine_control()),indent=2))


if __name__ == "__main__":
    main()
