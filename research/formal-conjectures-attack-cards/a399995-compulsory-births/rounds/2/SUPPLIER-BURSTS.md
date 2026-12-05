# A sparse arrival requires a burst of compulsory births at its supplier

Let $s$ be supplied by a positive parent $p$ by the visit on which $s$ first emits 5. Write $R_j$ for the positive pair count at $p$ on its $j$th departure, $R_0=0$, and $b_j=R_j-R_{j-1}$. The first batch includes all positive pairs already present at the first visit to $p$. Later batches count pairs born between consecutive visits. The $j$th child is $v_j=2j+R_j$. Set $v_0=0$ as a bookkeeping endpoint. Reading the children backwards from $s=v_r$ gives offsets from 0 to $s$ in steps $2+b_j$.

Use the authenticated 1,500,000-term checkpoint. For $2H<s$, an interior offset $d\le H$ whose value occurs in that checkpoint supplies a positive pair at $s$ with the older child position of value $s-d$. Different offsets and child positions yield different pairs. These witnesses also stay disjoint across different suppliers because the child positions identify their suppliers and the upper values are strictly above the midpoint. At first visit a single row can spend at most three such positions. At second visit the two distinct suppliers together can spend at most one. [Frozen cutoffs](../../../a399995-first-visits/README.md) · [Supplier identities and positional charging](../../../a399995-cross-parent/rounds/2/SUPPLIER-COST.md)

Put marks at 0, $H+1$, and each missing frozen label from 2 through $H$. Write $g_i$ for the gaps between successive marks. If a row can spend at most $q$ positions, one of the $q+1$ widest gaps has no interior landing. Some step on that row spans the entire gap. In particular, a single batch has at least the $(q+1)$st largest gap minus two births.

For any allowance $K\ge0$ the following lower bound controls the *distribution* of the births:
$$
\sum_j (b_j-K)_+ \;\ge\; \sum_i(g_i-K-2)_+ - q(K+2).
$$
To see this, truncate the offset path at $H+1$ and insert every missing-label mark. Shortening an edge and splitting an edge can only decrease the sum of positive excess lengths above $K+2$. The resulting partition differs from the marked one by at most $q$ landings. Splitting one interval reduces its excess by at most $K+2$. This proves the displayed bound including the virtual first-departure endpoint.

| Visit to $s$ emitting 5 | Supplier's position budget | One batch contains at least | Births in excess of the first eight per batch, summed over the row |
| --- | ---: | ---: | ---: |
| First | 3 | 42 | 64,860 |
| Second, zero-budget row | 0 | 44 | 64,890 |
| Second, other row | 1 | 43 | 64,880 |

For example, four gaps of width at least 44 would already force the first-row batch. The [certificate](supplier-bursts.json) records five, with their endpoints; the largest is the gap from 835,242 to 835,288. The [checker](supplier_bursts.py) authenticates both source tables and compares the bounds to 45,927 small path/allowance cases. The estimates hold for the entire future of the genuine sequence. They supply an independent reason to reject a proposed history in which the supplier has too few births to take the required steps.

If 3 supplied $s$, its positive pair count is exactly the number of earlier visits to 2, and its first batch is two. A hypothetical first-visit 5 on this route therefore requires **at least 42 visits to 2 in one interval between consecutive visits to 3**. A second-visit 5 requires at least 43 in one such interval on this row. These interval conditions supplement the [known total visit counts](../../../a399995-governed-rounds/rounds/3/THREE-ROW.md). A uniform cap on these bursts has not been proved.
