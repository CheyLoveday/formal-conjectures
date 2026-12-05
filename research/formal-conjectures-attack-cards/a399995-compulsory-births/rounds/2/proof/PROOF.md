# Counting before a parent's last departure

Fix a finite word through $T$ extending a genuine prefix ending at $B$. For each selected positive label $v$ retain the list $L_v$ of its children emitted in row order at positions in $[B,T-1]$. The label at $B$ is $x$. For a tracked parent $p$ let $\tau_p$ be its last completed departure within the block. The child after that departure is excluded from its pair count. The following argument determines compulsory child positions at or before $\tau_p$, even when the order of the intermediate parents is suppressed.

For every label $q$ except the final parent $a_{T-1}$, the last child $v$ of $q$ must subsequently depart. Thus $\tau_q<\tau_v$. Direct the edge from $q$ to $v$. Direct the final parent's edge to a special sink, even if $a_T$ has previous occurrences. Last departure times strictly increase along these edges. With all rows given, the result is an oriented tree toward the sink: each active label has one outgoing edge, and a strictly increasing path must terminate there. With only a subset of rows retained, follow paths as far as the selected evidence permits.

Let $F_v$ count departures from $v$ in $[B,\tau_p-1]$. It excludes the final departure from $p$. Initially $F_p=|L_p|-1$. If the last-exit path from $q\ne p$ reaches $p$, then $F_q=|L_q|$. For every other selected row use zero as the initial lower bound $f_q$. For any vector $f\le F$, let $Y_v(f)$ count $v$ among the first $f_q$ children of every selected $q$. These tokens have appeared in $(B,\tau_p]$. Thus
$$
F_v\ \ge\ [v=x]+Y_v(f)-[v=p].
$$
The first term is the seam parent. The last subtracts the current position, whose child has not arrived. Replace $f_v$ by the maximum of its current value and the right side, simultaneously over the selected rows. Iterate until stable. Exceeding a row's available length, or $|L_p|-1$ for $p$, rules out a proposed schedule. On any actual ordering the process terminates below $F$.

At stabilization, a lower bound for the new positive multiplicities in $(B,\tau_p]$ is the coordinatewise maximum of $Y(f)$ and $f_v+[v=p]-[v=x]$ for selected $v$. The two counts refer to potentially overlapping positions. Taking their maximum avoids counting a child again as the next parent. Add these lower bounds to the frozen histogram. If its positive pairs at $p$, plus twice the total visit rank of $p$, exceed the proposed last child, the row has a compulsory positive deficit. More selected rows can only strengthen the test.

## When all row lists are given the reconstruction is exact

For a chronological word, take all rows and apply the iteration. At stabilization, the inequalities $f_v\ge[v=x]+Y_v(f)-[v=p]$ sum to equality across all labels, since every listed child is issued once. A label without any outgoing stack through $T-1$ cannot appear before $\tau_p$, except potentially at $\tau_p$ itself, which is $p$ and does have an outgoing stack. Thus no inequality at such a label is omitted. The stabilized vector satisfies every flow equation with equality. Initializing with just the specified count at $p$ also suffices.

Start a walk at $x$ using the first $f_v$ entries of each stack. It eventually cannot take another step. If it stops at $v$, the number of departures already used there equals $f_v$. The walk has then received $f_v+1$ tokens at $v$, counting the initial token. The available stack entries in total provide $[v=x]+Y_v(f)=f_v+[v=p]$. Hence $v=p$. All $f_p=|L_p|-1$ earlier departures from $p$ were used, so the stopped walk has reached the required last occurrence of $p$. Until stopping, the ordered stack choices coincide with the given chronological word. Consequently the used counts are exactly $F$. They lie below $f$, and the iteration was bounded above by $F$, so $f=F$. This proves equality of every reconstructed multiplicity. The argument is valid for arbitrary numerical words with their actual row lists. On arbitrary proposed tables, independently checking that the lists arise on one walk is a separate requirement.

## Strict gain on first visits and both return branches

In the 105 word from round 1 the restricted rows 45 and 47 have children
$$
45:(38,42,45,47),\qquad 47:(40,43,47,49,51).
$$
The earlier row-only test admits the order 47 then 45. In the actual transition lists the last child from 45 is 47, hence all four positive positions at 45 are present when 47 finishes. The child tokens alone exposed just one of those four. The three extra 45s each pair with both frozen 2s. The lower bound rises from 51 to 57 against a proposed 51. Both selected singleton tests individually have nonpositive margins.

In the previous 109 word rows 43 and 51 each pass alone. An earlier child of 51 is 43. Before 51 can finish, 43 has to depart and its first selected child is 45. Four frozen 6s pair with this additional 45. Without that propagation the strengthened two-row margin is zero; after a single update the last 51 owes at least 61 against 57.

Three additional [adverse words](../adverse/words.json) pass the **entire** first-round row test. For the new first 109, rows 45 and 47 force a deficit of at least 3 at 47. For the return to 85 whose first child was 3, rows 11 and 15 force at least 3 at 15. For the return to 78 whose first child was 2, choose rows 12, 15, 19, 41 and 45. The last-exit chain $19\to45\to12$ places the entire 19 stack before the last 12. Its earlier children include 41 and 15. Their respective first children 11 and 10 must be present. With the unique frozen 1 and the two frozen 2s, these child positions supply one $1+11$ pair and two $2+10$ pairs. The last 12 owes at least 24 against 23. On this word none of the 20,475 four-row choices from its 28 rows forces any deficiency by this test. Adding rows preserves all lower bounds. Hence five is the least number of rows that can give a positive margin here by this particular calculation.

The [checker](stack_counts.py) compares reconstructed multiplicities with the true prefix at every tested deadline, including 2,187 exhaustive small word/checkpoint choices with and without last-exit initialization. It checks all maximum-size insufficient subsets for the three new controls and retains the chronology-free row-only schedules for the 105 and earlier 109. [Results](stack-counts.json)

Complete data recover the exact count in an individual candidate. The all-index step would require a proof that some such shortcoming must occur in *every* word proposing a first 5. The full-data reconstruction, by itself, gives an alternative way to calculate each candidate's deficits.
