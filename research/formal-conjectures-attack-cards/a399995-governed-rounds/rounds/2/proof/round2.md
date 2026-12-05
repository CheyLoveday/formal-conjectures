# Round 2 · when a pair can pay for a repeat

Fix a true checkpoint of length $b\ge3$. The only zeros are the first two positions. In the following positive block, keep the ordered departures of each positive parent $p$, including their positions and children. For two consecutive visits to $p$ at $u<v$ with children $y,z$, define the demand $d=z-y-2$. For its first visit in the block at $v$, use $u=b$ and $d=z-Q_b(p)-2$, where $Q_b$ counts all pairs at the frozen checkpoint.

## Interval accounting

A positive pair $(i,j)$ with $i<j$ is born at $j$. It can pay for demand $(p,u,v)$ precisely when $a_i+a_j=p$ and $u<j\le v$. For a true row the number of these pairs equals $d$. Indeed, the positive-pair counts at the two ends differ by these births. The two additional zero pairs come from the arrival of $p$ itself. For the first visit after the checkpoint, $Q_b$ includes all of its old zero pairs.

For any chosen set of demands, no pair pays twice. Distinct parents require distinct sums and the intervals for one parent are disjoint and half-open. If the complete candidate word is given, these count equalities, one per departure, are also sufficient to check the block. Fix the first new term to the actual successor at the checkpoint. In each parent row, the first equality fixes its first child and each later equality propagates the exact child from the preceding one. Check the final outgoing edge when that edge is part of the claim. Starting the checkpoint from a genuine prefix is essential.

Here is a necessary capacity test before the intermediate positive labels are known. For a selected family $S$ of demands, put $Y_j=\{p:(p,u,v)\in S,\ u<j\le v\}$. Let $L_j$ contain the allowed labels at each position strictly after the common checkpoint $b$ up to the last parent. A forced child gives a singleton. Let $c_b$ be the frozen multiplicity. Then
$$
\sum_{e\in S} d_e\ \le C(S):=
\sum_j\max_{z\in L_j}\sum_{p\in Y_j,\ p>z} c_b(p-z)
+\sum_{b<i<j}\mathbf 1\{\exists u\in L_i,\ z\in L_j:\ u+z\in Y_j\}.
$$
The first term bounds births paired to frozen positions. The second bounds births using two new positions. Use the same selected intervals in both terms. With fixed intermediate letters, the test counts eligible positions exactly. With permitted alternatives the separate maximizing choices may disagree. The formula assumes a nonempty allowed set at every required position.

## What the refined test eliminates

A genuine row for parent 80 departs at positions 116, 117 and 134 with children 80, 82 and 92. Replace only the middle child by 83. Both child lists grow by at least two. They have identical initial and final children and total demand eight, which equals the eight positive births over the full interval in either word. The modified interval demands are $(1,7)$, while births are $(0,8)$. The sole arrival available by the first deadline is 80 itself, which cannot participate in a positive pair of sum 80. The first deadline rejects the proposed history even when every subsequent intermediate label is free. In general, a legal $p\to p$ forces the next output to be $p+2$.

## The record obligation

For a record $w$ from parent $x$ at $t$, let $b$ now be its first visit and $F$ its first child. Let $X$ select its successive repeat intervals through $t$. The total positive-pair increment is $A=\sum_{e\in X}d_e$. Let $J$ count prior children already seen at $b$, and $U$ the other new labels after removing the distinct new prior children of $x$. Then $2D_t-w=G-(A+2J-2U)$ with $G=2D_b-F$. For any other demands $S$ in this block, the capacity bound gives
$$
A\le C(X\cup S)-\sum_{e\in S}d_e .
$$
Thus a family of competing, time-compatible demands for which the right-hand side plus $2J-2U$ is at most $G-7$ would close this repeat record. At a first departure $X$ is empty and $J=U=A=0$, leaving the separate condition $G\ge7$. The row identities control timing exactly on a specified word. They give no uniform lower bound on competing demand or new labels relative to $G$ for every future source word. This remains the missing comparison, even allowing both incoming edges.

## Source control

`python3 -B round2_checks.py PATH_TO_IRVINE_GZIP` verifies the original table SHA-256, then independently counts births through position 706,264, using the recorded index to select the candidate. It verifies incoming edges $500182\to499987\to499106$ by directly counting complementary positions. Parent 499,106 departs at 702,638 with child 496,409 and at 706,263 with child 501,119. There are exactly 4,708 new positive pairs, one old child and 1,928 other new labels. Hence the loss is $4708+2-2(1928)=854$ and the gap falls from 255,437 to 254,583. The file also regenerates 150 source terms, assigns 1,767 distinct positional births to 71 departures across 40 rows after the 64-term checkpoint, and checks the middle-child mutation. These checks assume the pinned table over the long prefix and directly recompute the stated edges.
