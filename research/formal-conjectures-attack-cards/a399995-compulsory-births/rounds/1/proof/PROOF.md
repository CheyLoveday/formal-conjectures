# A compulsory birth at the latest-finishing parent

Fix a genuine checkpoint at position $B$ after the two initial zeros. Fix an ordered continuation through position $T$ and some positive parent labels with departures at $B,\ldots,T-1$. For each selected $p$, retain its total visit rank $r_p$ through $T-1$ and the list $L_p$ of children it emitted at these departures in its own row order. Its last child is $b_p$. A proposed reordering must preserve this information and the checkpoint. The ranks also follow from frozen visits strictly before $B$ and the lengths of the selected rows. This argument forgets the order *between* rows. It works for an actual orbit or a proposed one.

For a set $S$ of these parents let $C(S)$ be the multiset of the frozen terms through $B$ together with every child in their lists. The extra tokens all correspond to distinct new positions in $(B,T]$. For a multiset $C$, let $R(C,p)$ count positive unordered position pairs at $p$. Define
$$
m_p(S)=2r_p+R(C(S)-\{b_p\},p)-b_p.
$$
Subtract exactly one copy, including when other children have that same value. If $p$ has the **latest** last completed departure among $S$, all the tokens in $C(S)-\{b_p\}$ are already present at that departure. The other selected parents' last children can be at its position. The two frozen zeros pair with all $r_p$ copies of $p$. Thus $m_p(S)$ is a lower bound for its last deficit. A positive $m_p(S)$ for **every possible latest parent** proves an unavoidable final deficit in $S$, regardless of the order between rows. Extra unselected rows or pairs can only increase the count.

## A two-row certificate against the 109 word

In the retained word ending $57,109,5$, consider only rows 44 and 51 after the 64-term checkpoint. Their child lists are $[48]$ and $[43,45,47,51,53,57]$. Their final visit ranks are 2 and 6. Each row alone attains margin zero. The frozen positive pair counts are 44 at 44 and 37 at 51. For 51 there are eight further pairs to its own earlier children, from $8+43$, $6+45$ and $4+47$ with frozen multiplicities 2, 4 and 2.

* If 44 finishes last, its count also includes the other row's 43 paired with the frozen 1. It owes at least 49 and proposes 48.
* If 51 finishes last, its count also includes the other row's 48 paired with the frozen 3. It owes at least 58 and proposes 57.

Deleting either row permits the other to finish at zero margin in the projection. This proves a compulsory contradiction using just two rows, even if their relative chronology is hidden. Row 38 independently has a positive singleton margin in the full word. At the first-visit terminal row 109 itself, the actual pair budget is exactly three. Its own terminal deficit is zero.

## Completeness for the selected data

Remove any row with $m_p(S)\le0$, provisionally treating it as the latest. Removing a row weakly decreases every surviving row's margin. Hence removals preserve every subset with strictly positive margins throughout, and peeling to a fixed point gives the greatest such set, independent of removal order.

An empty fixed point has a precise meaning. In the projection where child tokens from a row may be issued consecutively in their row order, and only the upper constraints at the last departure are checked with their fixed ranks, reverse the removal order and issue each row as a whole block. When $p$ finishes, the frozen tokens and the issued tokens other than $b_p$ are precisely $C(S)-\{b_p\}$ for its stage $S$. All the projected upper constraints therefore hold. Conversely a positive fixed point forbids every projected schedule. Such a block schedule need not arrange actual parent-to-child adjacencies or satisfy any lower bound or an earlier departure. It supplies a witness for deletion in the projected problem.

In the 171 control for 9, remove the two individually defective rows, 38 and 46. The remaining binary implications ($p$ must finish before $q$ when $m_p(\{p,q\})>0$) have no directed cycle. Nevertheless
$$
\{10,19,26,27,35,39,44,47,48,53,113\}
$$
is an obstruction. The margins in increasing parent order are $1,1,3,8,8,3,3,1,12,10,1$. Deleting **any one** row gives an explicit feasible block schedule of the remaining ten. All 2,047 proper subsets peel. This is inclusion minimality of this particular obstruction. In both genuine same-length continuations every row peels. The [checker](latest.py) regenerates both genuine continuations, checks all one-deletion schedules by literal positional counting, and compares peeling to all six orders on 216 small tables. Run it with Python 3 from this directory and compare stdout with [latest.json](latest.json).

For a uniform exclusion, one would need to prove that *every* hazardous candidate has a positive core (or another compulsory violation) from information justified along that history. These two examples do not imply such a core exists. Their final children 5 and 9 are both exact for their own candidate histories.
