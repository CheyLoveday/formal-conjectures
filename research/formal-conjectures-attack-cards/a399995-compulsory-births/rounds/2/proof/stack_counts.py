"""Force visible children and parents before the last departure from a selected row."""
from collections import Counter, defaultdict
from itertools import combinations, product
from pathlib import Path
import json
import sys

BASE = Path(__file__).resolve().parents[3]
sys.path.insert(0, str(BASE/'rounds/1/proof'))
from latest import Rows, genuine, positive_pairs


def stacks(word, seam):
    rows = defaultdict(list)
    for x, y in zip(word[seam-1:-1], word[seam:]):
        rows[x].append(y)
    return rows


def ancestry(rows, current, final_parent, selected):
    forced = {current}
    while True:
        more = {v for v in selected if v != final_parent and rows[v][-1] in forced}
        if more <= forced:
            return forced
        forced |= more


def close(rows, first, final_parent, p, selected, *, follow_tree=True, push=True):
    """Return counts lower bounds for the part of the excursion before final p."""
    selected = set(selected)
    must_finish = ancestry(rows, p, final_parent, selected) if follow_tree else {p}
    f = {v:len(rows[v])-(v==p) if v in must_finish else 0 for v in selected}
    steps = 0
    while True:
        children = Counter(y for v in selected for y in rows[v][:f[v]])
        forced = {v:max(f[v], (v == first) + children[v] - (v == p)) for v in selected}
        if f == forced or not push:
            break
        f = forced
        if any(k > len(rows[v])-(v==p) for v,k in f.items()):
            raise ValueError('insufficient departures to accommodate compulsory children')
        steps += 1
    arrivals = children | Counter({v:k + (v==p) - (v==first) for v,k in f.items()})
    return f, children, arrivals, steps, sorted(must_finish)


def case(word, selected, p):
    rows = Rows(word)
    f, children, arrivals, steps, ancestors = close(
        rows.children, word[63], word[-2], p, selected)
    frozen = Counter(word[:64])
    pair = lambda c: positive_pairs(frozen+c, p)
    base = 2*rows.rank[p]
    caps = rows.children[p][-1]
    core, before = rows.peel(selected)
    assert not core
    rows.check_order(before)
    individual = {}
    for v in selected:
        _, _, seen, _, _ = close(rows.children,word[63],word[-2],v,[v])
        individual[v] = 2*rows.rank[v]+positive_pairs(frozen+seen,v)-rows.children[v][-1]
    assert max(individual.values()) <= 0
    tau = max(i+1 for i in range(63,len(word)-1) if word[i] == p)
    literal = sum(a>0 and b>0 and a+b==p for a,b in combinations(word[:tau],2))
    assert 0 < base+pair(arrivals)-caps <= base+literal-caps
    return dict(rows={v:rows.children[v] for v in selected}, p=p, rank=rows.rank[p],
                parent_position=tau, proposed=caps, individual_margins=individual,
                row_only_schedule=before, latest_row_margins=rows.margins(selected),
                forced_ancestors=ancestors, iterations=steps, departures=f,
                visible_children=dict(children), guaranteed_new_counts=dict(arrivals),
                exact_positive=literal, frozen_positive=positive_pairs(frozen,p),
                positive_selected_children=pair(children), positive_with_parents=pair(arrivals),
                compulsory_deficit=base+pair(arrivals)-caps, actual_deficit=base+literal-caps)


def audit(word, seam):
    """Compare each reconstructed full-stack histogram to its own true deadline."""
    rows = stacks(word, seam)
    for p in rows:
        tau = max(i+1 for i in range(seam-1,len(word)-1) if word[i]==p)
        expected = Counter(word[seam-1:tau-1])
        wanted_arrivals = Counter(word[seam:tau])
        for tree in (True, False):
            f, children, seen, _, _ = close(rows,word[seam-1],word[-2],p,rows,follow_tree=tree)
            assert Counter(f) == expected and children==wanted_arrivals and seen==wanted_arrivals
    return len(rows)

def basic_rows(word, seam):
    rows = Rows.__new__(Rows)
    rows.seed = Counter(word[:seam])
    rows.rank = Counter(word[:-1])
    rows.children = stacks(word, seam)
    return rows


def compare_survivors():
    controls = json.loads((BASE/'rounds/2/adverse/words.json').read_bytes())
    selections = {'first109': ([45,47],47), 'return85': ([11,15],15),
                  'return78': ([12,15,19,41,45],12)}
    report = {}
    for control in controls:
        if control['id'] not in selections:
            continue
        selected,p = selections[control['id']]
        seam = control['seam']
        w = genuine(seam) + control['suffix']
        rows = basic_rows(w,seam)
        core, order = rows.peel(rows.children)
        assert not core
        rows.check_order(order)
        def score(S, q):
            f,children,counts,iters,anc=close(rows.children,w[seam-1],w[-2],q,S)
            cost = 2*rows.rank[q]+positive_pairs(rows.seed+counts,q)
            return dict(lower_child=cost, compulsory_deficit=cost-rows.children[q][-1],
                        departures=f, mandatory_ancestors=anc, iterations=iters)
        winner = score(selected,p)
        assert winner['compulsory_deficit'] > 0
        checked=0
        for S in combinations(rows.children,len(selected)-1):
            checked+=1
            assert all(score(S,q)['compulsory_deficit']<=0 for q in S)
        report[control['id']]=dict(checkpoint=seam,positions=len(w),hazard=w[-2],rank=w[:-1].count(w[-2]),
                                   first_child=w[w.index(w[-2])+1],rows={v:rows.children[v] for v in selected},
                                   p=p,witness=winner,all_rows=len(rows.children),
                                   maximum_smaller_cardinality=len(selected)-1,
                                   subsets_checked=checked,basic_core=core)
    assert report.keys()==selections.keys()
    return report


def main():
    seed=genuine(64)
    records = json.loads((BASE/'rounds/1/adverse/census.json').read_bytes())
    five = seed + records['census'][0]['shortest_suffix']
    other = seed + json.loads((BASE/'inputs/control-five.json').read_bytes())['matched_hazard']['post64']
    nine = seed + json.loads((BASE/'inputs/control-nine.json').read_bytes())['post64']
    a = case(five, [45,47], 47)
    b = case(other, [43,51], 51)
    assert (a['compulsory_deficit'],b['compulsory_deficit']) == (6,4)
    checked_words = checked_rows = 0
    for word in product((1,2,3), repeat=6):
        for seam in (1,3,5):
            checked_rows += audit(word,seam)
            checked_words += 1
    tests = [(word,64) for word in [five,other,nine,genuine(101),genuine(107),genuine(164)]]
    higher_rows = sum(audit(w,seam) for w,seam in tests)
    # A terminal label that also appeared earlier is allowed, including a repeated last pair.
    assert audit((1,2,2),1)==2 and audit((2,2,2),1)==1
    print(json.dumps(dict(matched_105=a,matched_109=b,empty_core_controls=compare_survivors(),
                         complete_word_checkpoint_controls=checked_words,
                         checked_small_rows=checked_rows,larger_histogram_checks=higher_rows),
                     sort_keys=True,indent=2))

if __name__ == '__main__':
    main()
