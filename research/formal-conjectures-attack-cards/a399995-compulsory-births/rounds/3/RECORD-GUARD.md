# Why the arbitrary-width examples cannot start from a genuine history

At the first appearance of a strict record $s$, write $D$ for the number of distinct positive labels *before* it, and $q$ for the positive pair count at its arrival. The integers from 1 to $s-1$ have $\lfloor s/2\rfloor$ complementary slots, including a midpoint when $s$ is even. Each occupied unequal slot contributes one distinct label for free and a second only if it supplies a pair. Thus $D\le\lfloor s/2\rfloor+q$.

Every occurrence of an earlier label $u\ge2$ has a positive supplier. The outputs from one positive parent increase by at least two. Its occurrences at $u$ are therefore supplied by different parent labels, so $c(u)\le D$. More generally, given a set $V$ of earlier output labels at least two, let $A(V)$ be the maximum size of a subset of $V$ whose members are at least two apart. Counting its positions by supplier gives
$$
\sum_{v\in V} c(v)\le A(V)D\le A(V)(\lfloor s/2\rfloor+q).
$$
This argument applies to the source and to candidate words enforcing the two-unit growth rule all the way from the genuine seed.

In the [arbitrary-width examples](proof/PROOF.md), $c(p-1)=t-4$ before the first $s$. In the first-visit construction $t=s$; on the two return constructions $t\ge\lfloor3W/4\rfloor$ and $s\le W+5$. The chosen scale $W>100$ makes $t-4>\lfloor s/2\rfloor+3$ on every branch. Yet $q$ is at most three. Taking $V=\{p-1\}$ rules out the entire family as genuine prefixes, even after adding other labels below the record while preserving the pair budget. The family proves unbounded certificate size for arbitrary starting histograms. A prospective bound on the genuine sequence must use how the checkpoint itself was generated.

## Counting parents that could actually afford a child

The [second construction](proof/balanced.md) passes the preceding degree test. It even has an explicit ordering where every positive parent's children grow by at least two. Its checkpoint still fails a stronger necessary condition. For any histogram $C$ of a prefix reached by the genuine sequence, let $Q_C(p)$ count all pairs of distinct positions at $p$, including the zeros. For every $u\ge2$,
$$
c_C(u)\le\#\{p>0:c_C(p)>0,\ Q_C(p)\ge u\}.
$$
Each copy of $u$ needs a different positive parent, and that parent had to count at least $u$ pairs by its own deadline. Taking a later histogram only increases its count. The same bound holds when all proposed children are at most their true counts and the two-unit row growth is enforced from the genuine start. Its failure rejects a prefix in every ordering.

For the new family, put $u=p-128$, where $p$ is the designated faulty parent in the later continuation. Write $m=2n-1$ as in the construction. Its singleton spacer labels lie between $W/3$ (rounded down) and $3W/8$. Any pair summing to a spacer consists of one low label and another spacer: two low labels are too small, two spacers are too large, and the other high labels already exceed the target. This includes pairing with zero. Since each spacer occurs once, its total pair count is at most the low mass. The 64-term seed, the added anchor and the two possible added low multiplicities bound that mass by $68+8\sqrt W<u$.

Only the nonspacer parents can therefore supply $u$. There are at most $2m+77$ positive nonspacer labels at the checkpoint, by counting the seed labels, the one anchor, at most two labels per programmed row, and the finitely many end labels in the construction. But that checkpoint requires at least $\lfloor(t-4)/(4(\lfloor\sqrt W\rfloor+1))\rfloor$ copies of $u$. Since $t\ge\lfloor3W/4\rfloor$ and $\sqrt W\ge1024(m+10)$, this exceeds $\sqrt W/8>2m+77$. Thus the entire strengthened family fails the eligible-parent bound, even if its prehistory is reordered.

In the smallest reported first-visit example, 4,223 copies need parents capable of emitting 380,636,032. Only 48 nonspacer parents are even candidates, and every spacer's pair count is below 90,181. [Checked counts](proof/balanced.json)

A prospective positive-deficit test can bound from both ends. For child $u$ after a checkpoint $B$ and before endpoint $C$, use the distinct parents that can reach $u$ by $C$ and whose pair count by $B$ has not already exceeded $u$. Under the nonnegative-deficit assumption, the upper constraint is necessary on every supplying row. If there are fewer jointly eligible parents than required copies (excluding any separately counted seam child), a remaining supplier whose frozen count already exceeds $u$ necessarily underpays. Finding this shortage for every hazardous history on the genuine sequence remains open.
