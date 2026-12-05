# Round 2 adverse return · exact outgoing rows along arbitrarily long incoming paths

The two matched histograms of Round 1 admit arbitrarily many common exact incoming transitions. One can also make *every departure from every parent on that suffix*, including its earlier visits in the filler, exact. The next record emits 5 on one branch and 11 on the other. The branch emitting 11 protects the whole crossing at threshold eight by the Round 1 argument. The construction requires earlier errors at other parents. This locates the information a source proof must recover.

## Complete two-step inverse menus

Write $C$ for either matched histogram of even maximum $M\ge114$ and $Q_c(y)$ for its unordered position-pair count at $y$, including zero partners. To undo the final $M$, remove one $M$. Every previous parent is precisely an occupied $p$ satisfying $Q_{C-e_M}(p)=M$. To undo this $p$, remove one $p$ as well and test the same condition with target $p$ and every occupied predecessor. These are exact local inverse tests. Source reachability of their starting histogram is a further requirement.

On $55\le y\le M-9$ the first histogram has
$$
g(y)=Q_{C-e_M}(y)=
\begin{cases}2y-1&y\text{ even},\\2y&y\text{ odd}.\end{cases}
$$
Indeed the baseline of two copies per label has $2y+1$ or $2y+2$ pairs. All the low multiplicity changes are at most 27, sum to $-1$, and no two can sum to $y>54$. Their linear contribution is $-2$. On $0\le y\le54$ the largest count is 107, by direct evaluation of these 55 explicit finite sums. For $M-8\le y\le M-1$, comparison to the low-only distribution gives $Q_{C-e_M}(y)\ge g(y)-12\ge2M-29>M$: the only high decreases are one each at $M-2,M-4,M-8$. Each removes at most four representations against a low label, and all other high changes are increases. The removal at $M$ contributes nothing below $M$.

Consequently the first predecessor exists just when $M\equiv2\pmod4$, in which case it is uniquely $p=M/2$ and $2p>M-1$. Removing its occurrence costs at most four representations at any $y$ from $p$ to $M-1$, since $y-p\le p-1$ and every such multiplicity is at most four. All $y\ge p$ therefore still have count greater than $p$. Below $p$ the counts are unchanged. For $M\ge218$, $p>107$, giving the entire second menu:

| $M$ modulo 8 | First predecessor | Second predecessor |
| --- | --- | --- |
| 0 or 4 | none | none |
| 2 | $M/2$ | none |
| 6 | $M/2$ | $(M+2)/4$ only |

For $M\equiv6\pmod8$ this second parent has $2q\le M-1$ and lies outside the half-maximum guard. For $114\le M<218$, take every occupied low parent up to 54 with count $p$, plus the even candidate $(p+1)/2$ if $p\equiv3\pmod4$ and it is at least 55. All such second parents are unguarded. The original unmodified one-edge controls at $M=222,886$ have precisely the same inverse paths at those parameters.

## The earlier departures of the inspected parents can all be exact

Begin at $p_0=56$ and put $p_{i+1}=g(p_i)$. Choose any even endpoint $M=p_k$ with $k\ge2$. Such endpoints occur at every even $k$. Start from the genuine 64-term seed, whose maximum is 47. Set one occurrence of every $p_i$, including $M$, aside for the final suffix. Each $p_i$ with $i<k$ had two occurrences in each full histogram because $p_i\le M/2$ lies above the low modifications and below the high ones. Its other occurrence belongs to the filler.

Take the leftover multiset in increasing order. Each time this earlier $p_i$ is appended, compute its exact child $q_i$ and put one copy of that child immediately after it, removing that copy from the future filler. This prescription is executable. At that time all labels below $p_i$ have their final multiplicities apart from one reserved occurrence of each earlier chain value. Earlier moved children lie below $p_i$ by induction. Relative to the full count $g(p_i)$, the missing second copy of $p_i$ costs two zero partners. Each of the $i$ earlier reserved labels costs at most four positive pairs, since the complementary multiplicity is at most four below $p_i$. It follows that
$$
2p_i-3-4i\ \le\ q_i\ \le\ p_{i+1}-2.
$$
Here $p_i>4i+3$ by induction starting at 56. Thus $p_i<q_i<p_{i+1}$. The forced label is supported, exceeds all seed labels, is outside the reserved chain, and belongs to a different interval from every earlier forced child. A copy is available.

Now append the reserved increasing list. At each $p_i<M$ all occurrences of every label at most $p_i$ have arrived, so the output is $g(p_i)$. At $M$ the full histogram has been restored and emits $2M-1$. The outputs from this record are 5 and 11. In both histories every earlier output from each suffix parent is now correct, in the exact ordered chronology, whether the parent occurs once or twice. The two multisets of label multiplicities also agree throughout the final incoming suffix up through the record. The unguarded early parents are possible because the filler already contains $M-1$.

For example the $M=222$ hazardous history has the complete rows $56\mapsto109,111$, $111\mapsto218,222$, $222\mapsto443$, $443\mapsto5$. The safe row ends with $443\mapsto11$. Other parents violate the source recurrence. Both witnesses first deviate at departure 64, giving 11 from 46 where the true output is 44. Parent 16 also fails row spacing, at departures 26 and 67 with children 19 and 17. A proof depending on exact outgoing rows throughout the *entire* past could detect these histories.

## Replay

With `round1.py` in the same directory, run `python3 round2.py` and compare with `round2.json`. The verifier uses carry-free integer polynomial multiplication to enumerate all local inverse parents, then ordinary folded summation to check every reported witness. It checks both matched histograms for each of the 444 even $M$ in $[114,1000]$. There are 222 parameters with an exact first predecessor, 109 with any second predecessor, and zero with a half-guarded second predecessor. It checks the original family at 222 and 886 and six explicit matched paths at 222, 886 and 3542. Both $M=222$ witnesses retain every departure row as a triple of one-based position, actual child and expected child. The reference mutation of position 66 fails at parent 44's second visit: the actual positive-pair count is 44, giving 48, while the mutation would require 43 to give 47.

This result refutes a relaxation with exact chronology restricted to all rows along any finite incoming path, density and the complete global multiplicity profile for these states. It leaves the repeat-loss inequality on the actual orbit open.
