# A dangerous parent supplied by 3 requires more than 802,000 visits to 2

Suppose a value $s$ receives a genuine arrival from 3, then emits 5 on that visit or a later visit. By the time 3 emitted $s$, the sequence must already have visited 2 at least **802,615 times** if $s$ emits 5 on its first visit, or **802,641 times** if it does so on its second. The first 1,500,000 terms contain only two visits to 2. If the arrival from 3 comes after the proposed output of 5, the argument does not apply.

## Frozen input

The earlier first-visit census excludes every positive parent already seen by position $T=1{,}500{,}000$ as a future supplier of 5. The least unseen sums that have at most three and at most one frozen pairs are 2,123,334 and 2,123,674, respectively, in the range starting at 10. Targets below 10 are covered at the seed or by their exact departure rows. These facts were replayed on the pinned table and continuation. Thus the relevant arrival of $s$ takes place after the checkpoint. Let $s_0$ be the corresponding lower bound and $q=3$ or $1$ the permitted positive-pair count. A pair already present when 3 emits $s$ persists until $s$ departs. [Earlier census and its assumptions](../../../a399995-first-visits/README.md) · [Frozen pair checker](../../../a399995-first-visits/direct_visits.py)

## Reflected earlier children

At the departure of 3 let $n$ and $m$ count visits so far to 3 and 2. The unique 1 gives $s=2n+m$. All the even values $2,4,\ldots,2m$ already occurred, because each of the $m$ visits to 2 has completed its departure. If $s\le 2m+1$, use the four frozen anchors $1,3,7,11$ for odd $s$ or $2,4,6,8$ for even $s$. Each has an available positive even complement, and all four anchors are below $s/2$. The four unequal slots rule out both hazards. A survivor therefore has $s>2m+1$, hence $n>s/4$.

Index the previous children of 3 backwards by $j=1,\ldots,n-1$. If $m_{n-j}$ was its then-current count of 2, its child was $s-\delta_j$ with
$$
\delta_j=2j+(m-m_{n-j}).
$$
The offsets start at two or higher and grow by at least two. Put $H=\lfloor(s_0-1)/2\rfloor$. If $\delta_j\le H$, its earlier child lies strictly above $s/2$. Each occupied offset then gives a different positive positional pair of sum $s$. The lower and upper labels cannot coincide. This works even if an earlier child occurred in the frozen table.

Let $A$ be the maximum number of nonconsecutive **unoccupied** offsets between 2 and $H$, using all currently guaranteed labels. An empty run of length $k$ supplies at most $\lceil k/2\rceil$. At most $q$ occupied offsets can be used on a dangerous row. Take $J=A+q+1$. The finite counts below give $4J<s_0$, so 3 has at least $J$ earlier children. Their last offset must exceed $H$. Since $m_{n-J}\ge2$, we get
$$
m-m_{n-J}\ge H+1-2J,\qquad m\ge H+3-2J.
$$

The first pass uses frozen labels. It forces enough visits to 2 that **every even offset through $H$ has appeared**. Only missing odd labels can now contribute to $A$. The second pass uses this extra support on the same history.

| Visit emitting 5 | $q$ | $H$ | First $A$ | First lower bound on $m$ | Updated $A$ | Last $J$ visits to 3 examined | Required intervening visits to 2 | Lower bound on total $m$ |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| First | 3 | 1,061,666 | 208,403 | 644,855 | 129,523 | 129,527 | 802,613 | **802,615** |
| Second | 1 | 1,061,836 | 208,486 | 644,863 | 129,597 | 129,599 | 802,639 | **802,641** |

Each occurrence of 2 after the checkpoint needs its own positive first-visit parent with zero positive pairs at that departure, since a positive parent outputs twice its visit number plus its positive-pair count. Thus these rows require at least 802,613 or 802,639 such distinct suppliers after the checkpoint. This restricts an actual route to 5 for all future time. A parent supplied by another value can still evade this argument.

Two algorithms reproduced the numbers. The first counts empty runs. The second uses a skip-or-take recurrence on separated offsets under the full positional-weight budget, including the new incidence of each guaranteed even child. Both use the same two authenticated input files. [Run-count checker](three_row.py) · [Counts](three-row.json) · [Independent weighted checker](controller/verify_three_budget.py) · [Independent counts](controller/three-budget-review.json)
