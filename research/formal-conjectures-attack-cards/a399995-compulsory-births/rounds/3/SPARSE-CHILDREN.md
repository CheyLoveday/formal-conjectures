# How many scarce children can one parent supply?

Fix a checkpoint whose frozen multiplicities are $c(d)$. Look at children emitted afterwards by **one** positive parent. Those children strictly increase by at least two. Select any of them $x_1<\cdots<x_k$ for which the positive pair count when the child is visited is at most $q$. It follows that
$$
\sum_{j<i}c(x_i-x_j)\le q\qquad(1\le i\le k).
$$
Indeed, every previously selected child position of value $x_j$ pairs with each frozen occurrence of $x_i-x_j$. One endpoint is post-checkpoint and the other frozen, so all the position pairs are distinct even for a numerical midpoint. The same inequality holds if the budget is imposed on a later visit to that child. On an ordered candidate with an exact low output, a violation above the permitted positive count certifies an omitted pair *at that departure*.

The first 16,384 terms already give the following packing bounds. A window of width $W$ contains $W$ consecutive integers. They hold on every subsequent interval of labels, regardless of when the children are emitted.

| Positive-pair budget $q$ | Window width | Maximum number passing the frozen-difference tests |
| ---: | ---: | ---: |
| 0 | 512 | 7 |
| 1 | 512 | 9 |
| 3 | 64 | 8 |

Translation puts the first selected label at zero. Extend a set to the right only when the new label lies at least two above its predecessor and its cumulative frozen cost is at most $q$. The [checker](sparse_children.py) enumerates this finite tree twice, once with explicit donor counts and once with bit sets partitioned by cost. Both give the same maxima at **every** smaller width. It also checks all subsets on small windows directly. A maximizing list in the [certificate](sparse-children.json) attains the difference test. Realizing that list in the recurrence is a separate constraint.

## Consequence for a hypothetical 5 supplied through 3

Suppose a visit to 3 at index $t$ emits $s$, and $s$ later emits 5 at output index $z$ (including immediately at $t+2$). Let $m,n$ be the visit counts to 2 and 3 through $t$. The unique 1 gives $s=2n+m$. We use the [previous parity and visit lower bounds](../../../a399995-cross-parent/rounds/3/SMALL-SUPPLIERS.md) for $m$ and $s$ on this route. At the checkpoint $T=1{,}500{,}000$ the counts of 2 and 3 are two and one. A later supplier of either 2 or 3 must be a fresh parent with positive count at most one. Every such label is at least $L=2{,}123{,}674$ by the [frozen census](../../../a399995-first-visits/README.md#round-3--which-parents-could-still-produce-5-or-9). The frozen final parent cannot emit either value.

There are $m+n-3$ new visits to 2 or 3 in $(T,t]$. Reserve a triple of positions for each visit: its supplier, the visit itself and its child. All these triples lie in $(T,t+1]$. No two visits are adjacent: after the checkpoint a 2 emits $2j\ge6$, and 3 emits $2n'+m'\ge6$. Two triples can overlap only in one position of a path $2\text{ or }3\to y\to2\text{ or }3$. A shortcut starting at 2 is impossible. At its $j$th departure, $j\ge3$, the child $2j$ already pairs the $j$ copies of 2 with the earlier child $2j-2\ne2$. Hence the next child of $2j$ exceeds 3.

Every overlap thus gives a distinct earlier child $y$ of the row of 3 with $L\le y\le s-2$ and at most one positive pair. To bound their number, let $A(w)$ be the computed capacity at width $w\le512$ for $q=1$, with $A(0)=0$. For a length $l=512a+b$, put $P(l)=9a+A(b)$. Tiling by consecutive windows proves the overlap count is at most $P(s-L-1)$. Counting distinct positions gives
$$
z\ \ge\ T+1+3(m+n-3)-P(s-L-1).
$$
Deleting the largest member of a roster gives $A(w+1)\le A(w)+1$. The tiling bound also increases by at most one per integer, including at a block boundary. With $m$ and the parity fixed, raising $s$ by two increases $3n$ by three and the subtracted bound by at most two. At fixed $s$, raising $m$ by two increases $3(m+n)$ by three. Thus the right side is minimized, for these bounds, at the coordinatewise least admissible $s,m$ of the correct parity.

| Visit to $s$ emitting 5 | Parity of $s$ | Lower bound on $s$ | Lower bound on $m$ | Earliest possible output index $z$ |
| --- | --- | ---: | ---: | ---: |
| First | Odd | 2,667,885 | 802,615 | **6,696,175** |
| First | Even | 3,210,452 | 802,616 | **7,500,488** |
| Second | Odd | 2,668,157 | 802,641 | **6,696,615** |
| Second | Even | 3,210,564 | 802,642 | **7,500,695** |

Only arrivals supplied by 3 before the proposed 5 are covered. The bounds use a frozen prefix, a proved counting inequality and an exhaustive finite difference calculation. They require no assumed values of later terms. Other large suppliers still leave both ranks for 5 open.
