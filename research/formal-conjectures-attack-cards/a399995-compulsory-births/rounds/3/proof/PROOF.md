# The number of parent rows required can grow arbitrarily

For every $n\ge1$ there is a frozen checkpoint and a continuation on which the [forced-count test](../../2/proof/PROOF.md) requires **exactly $n+1$ selected parent rows** to find any compulsory positive deficit. There are examples ending in each of the three patterns
$$
s\to5,\qquad s\to2\to\cdots\to s\to5,\qquad s\to3\to\cdots\to s\to5.
$$
The first $s$ is a strict record. Every subsequent departure from the checkpoint onward is exact on the displayed word except for one repeat parent. Its last child is short by exactly one. The hazardous final edge is exact in each case. This result concerns continuations **from prescribed histograms**. Each frozen word begins with the genuine 64 terms, followed by an artificial filler before the checkpoint. The filler is allowed to violate the recurrence. The result leaves open a bound that uses reachability of the checkpoint from the original seed.

## A chain conceals one contributing position

Write $D=47$ for the largest term in the genuine 64-term seed. It occurs once. Let $m=2n-1$. After the checkpoint the following parent path is proposed:
$$
x_0\to x_1\to\cdots\to x_m\to p\to t .
$$
The frozen word ends in $x_0$. All of the $x_i$ are fresh on their indicated visits. The label $p$ has been visited once in the frozen word, emitting $t-2$ exactly. Put $x_n=y=p-D$. Choose the other large labels in a common interval so that two high labels sum to more than any target, and the only high labels in $[p-D,p-1]$ are the filler label $p-1$ and the possible new $y$. In particular the fillers $y-1$ cannot contribute at $p$ because $D+1$ is absent. The checkpoint and the choices of labels below give
$$
2\cdot2+R_B(p)=t,\qquad 2\cdot2+R_{\tau_p}(p)=t+1.
$$
The single added pair is the marker position $y$ with the frozen $D$. The genuine first departure at $p$ in this prescribed word was $t-2$. Its proposed increase is exactly two and its one new positive pair has been omitted. At every other parent the corresponding deficit on the continuation is zero.

A roster detecting a positive deficit must include $p$, by exactness on the other rows and soundness of the test. To see the missing marker before $p$, the selected rows must supply either all $n$ rows $x_0,\ldots,x_{n-1}$ or all $n$ rows $x_n,\ldots,x_m$. The first group delivers the marker along the walk starting at the seam. In the second group, $x_n$ is a forced ancestor and its *parent position* is visible even if the preceding child-emitting row is omitted.

For necessity, delete any row from each of these groups. Initialization of the test before $p$ gives its own zero prior departures in the block and the full rows in the uninterrupted selected suffix ending at $x_m\to p$. It forces no outgoing entries from the later path starting at $t$. The only additional initial token comes from $x_0$. Single-entry stacks along the chain propagate each token forward to the first absent row, where they stop. Thus neither the propagation from the seam nor the forced suffix reaches $y$. Taking the maximum of child and parent demands cannot introduce a new $y$ in either way. No other post-checkpoint label pairs at $p$ with the frozen terms, and two new high labels cannot yield $p$. Hence the computed deficit is zero. This proves the lower bound $n+1$. Including either whole group and $p$ attains it. The other continuation branches occur later than $p$ and cannot force earlier tokens on this path.

## Realizing all the required counts

The 64-term seed has positive multiplicities $c(1)=1,c(2)=2,c(3)=1,c(4)=2,c(6)=4,c(7)=1,c(8)=2,c(15)=2,c(16)=1,c(47)=1$, and no 5 or 9. We add no further zeros. For a first-visit ending take $s=t$. Make the checkpoint contain $t-4$ copies of $p-1$, one $s-1$, and $x_{i+1}-2$ copies of $x_i-1$ for $i<m$. At $x_m-1$ the multiplicity is $p-2$. Append $p,t-2,x_0$ in that order after those fillers. Each stack entry along the fresh high path is exact, because the only supporting value slot for $x_i$ is $1+(x_i-1)$. At the first $p$ the child is $t-2$. At the second $p$ the three units of increase required are the two new zero partners and the marker pair. The proposed child $t=s$ has exactly the three positive pairs at its first visit: one $1+(s-1)$ and two $2+(s-2)$. Its exact next value is 5.

On the two return branches take $t<s$. First add $e$ copies of 8 to the frozen word. For the branch beginning with 2 the exact low successors after the first $s$ are $2,6,16,W$, with
$$
W=28+2e+\binom e2.
$$
This follows from the increase in the midpoint count at 16. For the branch beginning with 3 these successors are $3,6,15,W$ with $W=20+e$, from $7+8$. The displayed constants include the new low positions. In each case choose $e$ so $W$ is odd and arbitrarily large. Set $s=W+1$ on the 2 branch or $s=W+5$ on the 3 branch, so $s$ is even. Program the intervening new supplier $t$ by $c(t-1)=s-4$; one $t-2$ in the frozen word pairs with the two 2s. Thus $t\to s$ is exact. There are $(s-2)/2$ copies of $W-4$ in the frozen word. The two frozen 4s give $W\to s$ exactly. The complement of $W-4$ at $s$ is 5 or 9 and remains absent. On the 2 branch there are no positive pairs at the first $s$ and the later $W=s-1$ creates precisely $1+W$. On the 3 branch put one $s-1$ in the frozen word. It supplies the sole positive pair throughout the excursion; the later $W=s-5$ has no mate. Both branches give an exact second $s\to5$.

For an explicit separation in all three constructions let $K=4(D+1)$, choose $W\ge16K(m+6)$ (a free scale on the first branch), set $A=\lfloor3W/4\rfloor$, and take $x_i=A+Ki$ except for $x_n=p-D$. Put $p=A+K(m+2)$ and $t=p+K$. The stride separates the $D$-neighborhoods of the ordinary path labels. All low terms are at most $D$; all high ones are at least $A-1$ and even the largest target is below $2(A-1)$. The exceptional neighboring labels at $p,t,s,W$ are precisely those considered above. In particular using many 8s to set $W$ does not produce any additional high-target pairs.

The [checker](width.py) evaluates the suffix by exact multiplicities, verifies the earlier $p\to t-2$ and tests the two minimum rosters. At $n=1$ it also expands each prescribed word and counts index pairs by scanning its positions. For $1\le n\le4$ it checks all 993 length-$n$ rosters containing the sole faulty row across the three branches. The cases $n=8,20$ audit the full paths and both attaining rosters. [Checked cases](width.json)

A fixed-size forced-count search cannot close 5 using only the frozen counts and that subcollection of future rows over this class. For A399995 the remaining mathematical opportunity is to use a restriction on how the frozen high multiplicities and their earlier departures arose, or to prove that a roster whose size can grow with the history always detects an omission there.
