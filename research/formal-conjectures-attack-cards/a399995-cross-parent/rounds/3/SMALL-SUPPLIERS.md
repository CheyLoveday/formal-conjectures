# Parity bounds for a future source of 5 supplied by 3

Suppose 3 has supplied a value $s$ by the time $s$ emits 5. Write $q=3$ if $s$ emits 5 on its first visit and $q=1$ if on its second. By the [previous visit-to-3 theorem](../../../a399995-governed-rounds/rounds/3/THREE-ROW.md), at the departure from 3 the number $m$ of completed visits to 2 is at least 802,615 or 802,641 respectively. Since there is exactly one 1, the $j$th visit to 2 emits $2j$, and the $n$th visit to 3 emits $2n+m$. Hence $m$ and $s$ have the same parity. All even labels from 2 to $2m$ have already occurred.

For odd $s$, choose the $q+1$ largest frozen odd positions by value. Write $b$ for the smallest of these values. Every anchor is smaller than $s$ by the frozen cutoff. If $s\le 2m+b$, every anchor has a positive even complement at most $2m$. Each gives a distinct positional pair, even when two anchor positions carry the same odd value. This exceeds the budget. Thus $s\ge 2m+b+2$ by parity.

For even $s=2k$, the even children give a pair for each $1\le i<j\le m$ with $i+j=k$. For $k\le m$ there are $\lfloor(k-1)/2\rfloor$ such pairs, already more than $q$ at the frozen cutoff. For $m<k\le 2m$, there are $m-\lfloor k/2\rfloor$. Thus every survivor satisfies $s\ge 4m-4q$, also true for $k>2m$. The table uses the least admissible $m$ of the correct parity.

| Visit at which $s$ emits 5 | Minimum odd $s$ | Minimum even $s$ |
| --- | ---: | ---: |
| First | 2,667,885 | 3,210,452 |
| Second | 2,668,157 | 3,210,564 |

There is also a restriction on supplier 4. At its departure $R(4)=c(3)+\binom{c(2)}2$ because 1 occurs once. If both multiplicities were at most 1,135 this would be at most 644,680, below the [all-supplier bounds](../2/SUPPLIER-COST.md) on both routes. Therefore a dangerous arrival supplied by 4 requires at least 1,136 occurrences of either 2 or 3 by that emission.

These are necessary conditions on specific suppliers. The [replay](small_suppliers.py) identifies the four frozen odd positions, checks the formula for 418 small cases and checks the exact even boundary for each row. [Frozen results](small-suppliers.json)
