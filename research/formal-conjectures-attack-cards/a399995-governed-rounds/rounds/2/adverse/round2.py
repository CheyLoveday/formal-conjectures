"""Check both inverse steps exhaustively, then retain complete outgoing rows on two witnesses."""
from collections import Counter, defaultdict
import json

from round1 import family, seed


def matched(m, safe):
    c = family(m, False)
    c[m-1], c[m-3] = (9, 3) if safe else (3, 9)
    for j in (2, 4, 8):
        c[m-j] = 1
    return c


def count(c, s):
    ans = sum(c[i]*c[s-i] for i in range((s+1)//2))
    if s%2 == 0:
        h = c[s//2]
        ans += h*(h-1)//2
    return ans


def menu(c, target):
    """Multiply exact count polynomials with carry-free base 2^64."""
    top = max(c)
    assert sum(c.values())**2 < 2**64 and all(v>=0 for v in c.values())
    coeffs = b"".join(c[x].to_bytes(8, "little") for x in range(top+1))
    packed = int.from_bytes(coeffs, "little")**2
    product = packed.to_bytes((2*top+1)*8, "little")
    result=[]
    for p in range(top+1):
        twice = int.from_bytes(product[8*p:8*p+8], "little") - (c[p//2] if p%2==0 else 0)
        assert twice >= 0 and twice%2 == 0
        if c[p] and twice == 2*target:
            result.append(p)
    return result


def menus(m, safe, original=False):
    c = family(m, False) if original else matched(m,safe)
    c[m] -= 1
    oldmax = max(v for v,n in c.items() if n)
    first = menu(c,m)
    assert first == ([m//2] if m%4 == 2 else [])
    second = {}
    for p in first:
        assert c[p] and count(c,p) == m and 2*p > oldmax
        c[p] -= 1
        second[p] = menu(c,p)
        expected = [i for i in range(1,55) if c[i] and count(c,i) == p]
        if p%4 == 3 and (p+1)//2 >= 55:
            expected.append((p+1)//2)
        assert second[p] == expected
        assert all(count(c,v)==p and 2*v <= oldmax for v in second[p])
        c[p] += 1
    return first,second


def make_witness(chain,safe):
    m = chain[-1]
    c = matched(m,safe)
    base = seed(64)
    remain = c.copy()
    remain.subtract(base + chain)
    assert min(remain.values()) >= 0
    # Every internal chain parent has a second copy in the high filler.
    # Make its earlier departure exact by moving the computed child forward.
    lead = list(base)
    past = Counter(lead)
    later = dict(zip(chain, chain[1:]))
    for v in sorted(remain):
        while remain[v]:
            lead.append(v)
            past[v] += 1
            remain[v] -= 1
            if v in later:
                wanted = count(past,v)
                assert v < wanted <= later[v]-2 and remain[wanted] >= 1
                lead.append(wanted)
                past[wanted] += 1
                remain[wanted] -= 1
    prefix = lead + chain
    assert Counter(prefix) == c
    h = prefix + [2*m-1, 11 if safe else 5]
    rows = defaultdict(list)
    first_illegal = None
    first_bad_spacing = None
    first_chain = len(prefix)-len(chain)+1
    counts = Counter()
    for i,v in enumerate(h[:-1],1):
        counts[v] += 1
        child = h[i]
        exact = count(counts,v)
        if child != exact and first_illegal is None:
            first_illegal = [i,v,child,exact]
        if v>0 and rows[v] and rows[v][-1][1]+2>child and first_bad_spacing is None:
            first_bad_spacing = [v,rows[v][-1][0:2],[i,child]]
        if i >= first_chain:
            assert child == exact
        rows[v].append([i,child,exact])
    assert first_illegal[0] >=64 and first_illegal[0] < first_chain
    chain_rows = {v: rows[v] for v in chain+[2*m-1]}
    assert all(child == expected for row in chain_rows.values() for _,child,expected in row)
    assert all(all(b[1]>=a[1]+2 for a,b in zip(row,row[1:])) for row in chain_rows.values())
    return {"M":m,"safe":safe,"legal_suffix":chain+[2*m-1,h[-1]],"exact_suffix_edges":len(chain)+1,
            "first_illegal_departure_index_parent_child_exact":first_illegal,
            "first_failed_row_spacing":first_bad_spacing,"all_departures_of_each_suffix_parent":chain_rows,
            "ordered_rows":dict(sorted(rows.items())) if m==222 else None}


def mutation():
    source = seed(66)
    assert source[63:] == [44,44,48] or source[64:] == [44,48]
    c = Counter(source[:65])
    assert count(c,source[64]) == 48
    return {"source_position":66,"parent_at_65":source[64],"parent_rank":c[source[64]],"exact_child":48,
            "mutated_child":47,"mutated_positive_pairs_claim":47-2*c[source[64]],
            "actual_positive_pairs":48-2*c[source[64]]}


def main():
    examples = {}
    census = Counter()
    for m in range(114,1001,2):
        a,b = (menus(m,safe) for safe in (False,True))
        assert a==b
        first,second = a
        census["M_values"] += 1
        census["paired_cases_both_histograms"] += 2
        census["with_exact_first_predecessor"] += bool(first)
        census["with_any_exact_second"] += any(second.values())
        census["with_half_guarded_second"] += any(2*u > m-1 for row in second.values() for u in row)
        if m in (114,194,218,222,226,886):
            examples[m] = {"first":first, "second":second}
    original = {m:menus(m,False,True) for m in (222,886)}
    branches = []
    chain=[56]
    for i in range(6):
        v=chain[-1]
        chain.append(2*v if v%2 else 2*v-1)
        if len(chain)>=3 and chain[-1]%2 == 0:
            branches.extend(make_witness(chain[:],safe) for safe in (False,True))
    low = matched(222,False)
    result={"census":census, "menu_examples":examples,"original_one_guard_controls":original,
            "low_anchor_max_through54":max(count(low,u) for u in range(55)), "matched_backward_paths":branches,
            "position66":mutation()}
    print(json.dumps(result,indent=2,sort_keys=True))


if __name__=="__main__":
    main()
