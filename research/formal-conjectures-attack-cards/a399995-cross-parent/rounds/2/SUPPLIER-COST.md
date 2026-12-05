# How much pair growth does a dangerous supplier need?

Let a positive parent $p$ emit $s$ on its $r$th visit. Its output is $s=2r+R(p)$, where $R$ counts positive pairs of distinct positions in the prefix at that departure. Each positive pair has one sum. The previous $j$th child backwards in this row was $s-d_j$ with
$$
d_j=2j+R(p)-R_{\mathrm{then}}(p).
$$
The offsets are at least two and grow by at least two per step. This applies to **any** positive supplier.

Fix the authenticated checkpoint of 1,500,000 terms. A future parent emitting 5 was absent from that checkpoint and must have value $s\ge2{,}123{,}334$ on the first-visit route, or $s\ge2{,}123{,}674$ on the second. The preceding campaign proved these statements from the frozen pair counts and old-parent census. [Cutoffs and input checker](../../../a399995-first-visits/README.md)

For any $2H<s$, the child at offset $d_j\le H$ lies above $s/2$. Every frozen occurrence of $d_j$ supplies a distinct pair of sum $s$ with that particular child position by the hazardous visit. These witnesses are disjoint across different offsets and across different suppliers, even if two suppliers emitted the same earlier child value. Write $q$ for the number of such pairs that a row can spend. Let $A_q(H)$ be the maximum number of nonconsecutive offsets in $[2,H]$ whose total frozen multiplicity is at most $q$, and put $J=A_q(H)+1$.

If there were at least $J$ earlier children, $d_J\ge H+1$, hence $R(p)-R_{\mathrm{then}}(p)\ge H+1-2J$. If there were fewer, $r\le J$, hence $R(p)=s-2r\ge H+1-2J$. Both cases give $R(p)\ge H-1-2A_q(H)$.

At a first visit emitting 5, its one supplier has budget at most three. At a second visit emitting 5, its two arrivals had distinct positive suppliers: a fixed positive parent increases its children by at least two. Only one positive positional pair exists at the return, so one supplier has budget zero and the other at most one. Moreover, since their target sums differ, the positive pairs underlying their own outputs at their respective departure times are also disjoint.

| Hypothetical route to 5 | $H$ | Budget | $A_q(H)$ | Required positive pairs at supplier |
| --- | ---: | ---: | ---: | ---: |
| First visit | 1,061,663 | 3 | 208,404 | 644,854 |
| Second visit, a row with no occupied offset | 1,061,783 | 0 | 208,459 | 644,864 |
| Second visit, other row | 1,061,783 | 1 | 208,460 | 644,862 |

Thus the two suppliers of a hypothetical second-visit 5 must account for **at least 1,289,726 distinct positive pairs** between them. These pairs sum to the two supplier labels. The outstanding witness must sum to $s$ itself.

The checker maximizes the lower bound over all admissible heights up to half the frozen cutoff. At each offset it compares skipping the offset with taking it, spending its frozen multiplicity and skipping its neighbor. It compares this recurrence to literal subset enumeration on 4,374 small cases. The proof needs only the upper capacities at the displayed heights. Counting a maximum subset of unoccupied offsets and adding the budget gives the same upper bounds there. [Checker](supplier_cost.py) · [Results](supplier-cost.json)
