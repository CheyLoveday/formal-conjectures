"""Exhaustive walk controls, then an actual prime panel with a certified horizon."""
from bisect import bisect_right
from itertools import product
import json
from math import isqrt


def walk_checks(n=14):
    legal = ends = words = 0
    for steps in product((1, -1), repeat=n):
        stack, rises, pops = [], [], {}
        depth = 0
        for j, step in enumerate(steps):
            if step == 1:
                stack.append(len(rises))
                rises.append(j)
                depth = 0
            elif not stack:
                break
            else:
                depth += 1
                a = stack.pop()
                pops[a] = j
                # This must hold even when the consecutive falls
                # matched rises with nonconsecutive prime indices.
                assert len(rises) - a >= depth
                assert all(i in pops for i in range(a, len(rises)))
                level, first = 0, None
                for h in range(rises[a] + 1, n):
                    level += steps[h]
                    if level < 0:
                        first = h
                        break
                assert first == j
                ends += 1
        else:
            legal += 1
    for bits in product('RB', repeat=n):
        word = ''.join(bits)
        b = word.count('B')
        b2 = sum(word.startswith('BB', i) for i in range(n))
        assert b - b2 == sum(x == 'B' and (not i or word[i-1] == 'R')
                             for i,x in enumerate(word))
        for d in range(2, 7):
            rd = sum(word.startswith('R'*d, i) for i in range(n))
            assert rd >= n-d+1-d*b+(d-1)*b2
        words += 1
    assert 'BBB'.count('BB') == 1 and sum('BBB'.startswith('BB', i) for i in range(3)) == 2
    return dict(length=n, legal=legal, pops_including_legal_prefixes=ends, label_words=words)


def panel(limit=200000, horizon=1000000):
    sieve = bytearray([1]) * (horizon + 1)
    sieve[:2] = bytes(2)
    for i in range(2, isqrt(horizon)+1):
        if sieve[i]:
            sieve[i*i::i] = bytes(1+(horizon-i*i)//i)
    primes = [i for i,p in enumerate(sieve) if p]
    count = bisect_right(primes, limit)
    # R_j < p_(3j). By the horizon, levels 1 through count are permanent.
    assert len(primes) >= 3*count
    stack, fall, level = [], {}, 0
    last = {}
    for t in range(2, horizon+1):
        if sieve[t]:
            stack.append(t)
            level += 1
            last[level] = t
        elif t % 2 == 0 and sieve[t//2]:
            fall[stack.pop()] = t
            level -= 1
    # Independent last rises and suffix minima from pi, at every small prime.
    assert stack[:count] == [last[j] for j in range(1,count+1)]
    assert stack[:5] == [2,11,17,29,41]
    survivors = set(stack)
    low = horizon
    for t in range(horizon, 1, -1):
        diff = bisect_right(primes,t) - bisect_right(primes,t//2)
        low = min(low,diff)
        if t <= limit and sieve[t]:
            assert (diff == low) == (t in survivors)
    p = primes[:count]
    word = ''.join('R' if q in survivors else 'B' for q in p)
    run = {w:sum(word.startswith(w,i) for i in range(count))
           for w in ('RR','RRR','BB','BBB','BBBBB','B'*10)}
    ri = [i for i,x in enumerate(word) if x == 'R']
    terms = [p[j]-p[i+1] for i,j in zip(ri,ri[1:])]
    assert terms.count(0) == run['RR']
    assert sum(terms) == sum(p[i+1]-p[i] for i in range(ri[-1]) if word[i]=='B')
    # All origin bounds here use integer lengths, independent of floating point logs.
    good, indices, delayed = 0, set(), set()
    for t in range(limit//2, p[ri[-1]]-40):
        if bisect_right(p,t+40) != bisect_right(p,t):
            continue
        left = bisect_right(p,t//2)
        right = bisect_right(p,(t+40)//2)
        if right-left < 3:
            continue
        j = bisect_right(stack,t)-1
        assert terms[j] > 40 and ri[j+1]-ri[j]-1 >= 3
        assert p[ri[j]+1] <= t < t+40 < p[ri[j+1]]
        good += 1
        indices.add(j)
        if 2*p[left] > t+20:
            q = p[bisect_right(p,t)-1]
            # There may have been a preceding fall since q, so recover
            # the actual first pop of this interval by inverse matching below.
            delayed.add(2*p[left])
            assert q not in survivors
    inverse = {v:k for k,v in fall.items()}
    assert all(f-inverse[f] > 20 for f in delayed)
    assert 0 < len(indices) < good <= sum(terms[i] for i in indices) and delayed
    # Preserve the exploratory 80-unit comparison even if it is empty.
    longer = sum(bisect_right(p,t+80) == bisect_right(p,t) and
                 bisect_right(p,(t+80)//2)-bisect_right(p,t//2) >= 3
                 for t in range(limit//2, p[ri[-1]]-80))
    return dict(origins_80=longer, limit=limit, horizon=horizon, primes=count, horizon_primes=len(primes),
                ramanujan=len(ri), overlapping=run, completed_terms=len(terms),
                origins=good, distinct_ramanujan_gaps=len(indices),
                distinct_delayed_first_pops=len(delayed), gap_mass=sum(terms[i] for i in indices))


if __name__ == '__main__':
    if not __debug__:
        raise SystemExit('Enable assertions')
    print(json.dumps(dict(walks=walk_checks(), primes=panel()), indent=2))
