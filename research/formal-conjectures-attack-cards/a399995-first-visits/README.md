# A399995 · first visits and the record gap

**Every positive parent seen in the first 1,500,000 terms is permanently excluded as a source of 5.** A future 5 would have to follow a parent unseen at the 1,500,000-term checkpoint, of value at least 2,123,334 on its first visit or 2,123,674 on its second. The record bound holds through record position 1,502,039. The sequence avoids 5 through 1,502,871 and 9 through 1,502,870. Both all-index assertions remain open. [Pinned declaration](https://github.com/google-deepmind/formal-conjectures/blob/4a79bdd806e91fa43e1c941ed45da245305c145e/FormalConjectures/OEIS/399995.lean) · [OEIS](https://oeis.org/A399995) · [Previous record argument](../a399995-repeat-records/README.md)

At position $t$ let $x=a_t$, $w=a_{t+1}=Q_t(x)$, where $Q_t(s)$ counts unordered pairs of distinct positions in the official one-based prefix with sum $s$. Let $D_t$ count distinct positive labels and $M_t$ the maximum. A record means $w>M_t$. The initial zeros are at positions 1 and 2. The Lean extension at position zero contributes no pair. A positive parent can be visited several times. Its child is the value immediately after that visit.

## What would close 5, then 9?

After the 64-term seed, $2D_t-w\ge7$ at each record suffices for 5. Replacing 7 by 15 suffices for both. For each newly exposed sum $M_t<s\le w$, all $D_t$ positive labels lie in $[1,s-1]$. Their unequal complementary pairs number at least $D_t-\lfloor s/2\rfloor$. This gives four or eight earlier representations respectively. Pair counts persist. Appending the current positive label contributes two more pairs at its own sum, one per zero. At the seed, every sum from 6 through 47 already has at least eight pairs, the first 64 values avoid 5 and 9, and the next value is 44. Induction on time, extending the protected interval at each new maximum, keeps every later term at least 6 or at least 10.

## Round 1 · count first arrivals together

For a positive parent $y$ on its first visit at $b$, appending $y$ contributes exactly two zero pairs and one distinct label. Its first child $F$ therefore satisfies
$$
2D_b-F=2D_{b-1}-Q_{b-1}(y).
$$
This cancels the cost of the arrival exactly. It reduces a record bound at a fresh parent to a question about the prefix immediately before that parent's birth. The standalone Lean proof checks this equivalence for any threshold. [FirstVisits.lean](FirstVisits.lean)

Several new parents producing the same child compete for the same pairs of positions. Fix an earlier checkpoint $B$ with both zeros, and a set $Y$ of distinct positive parents absent by $B$. Suppose all first emit $v$ and the last parent is visited at $B+h+1$. Put $d_y=v-2-Q_B(y)$. Each $d_y$ counts new positive pairs at sum $y$ before that parent's birth. The sums differ, so the same pair cannot pay twice. With $c_B$ the frozen multiplicities, put $P=\max_{z>0}\sum_{y\in Y,\,y>z} c_B(y-z)$. Each of the $h$ new positions can supply at most $P$ pairs with the checkpoint and the new positions supply at most $\binom h2$ pairs among themselves. Thus $d_y\ge0$ and $\sum d_y\le hP+\binom h2$. Round 4 incorporates the forced children and returning parents.

There is also a finite way to verify every possible source. For $l\le t\le r$, monotonicity gives $2D_t-Q_t(s)\ge2D_l-\max_uQ_r(u)$. We chose successive endpoints using growth in the count of first visits and split an interval if necessary. **48 contiguous intervals** certify $2D_t-Q_t(s)\ge15$ for **every natural sum** and $64\le t\le1{,}500{,}000$. In the tight cell $[117,140]$, $D_{117}=62$ and $\max Q_{140}=109$ at sum 92. The minimum on the actual 6,622 post-seed record departures through position 1,500,000 was **25** at position 80. Integer multiplication and a modular transform independently reproduced every cell. An infinite proof using these cells would need control of each next right endpoint. [Epochs and witnesses](epochs.json) · [Verifier](first_arrivals.py)

## Round 2 · restart every record at its parent's first departure

Fix a record from $x$ at time $t$. Let $b$ be its first visit, $F=a_{b+1}$, and $k$ its number of additional visits through $t$. At the $j$th visit the child equals $2j$ plus the positive positional pairs summing to $x$. Those positive pairs persist, so the children from the same parent increase by at least two. Among the $k$ earlier children of $x$ at visits in $[b,t)$ let $J$ count those whose labels were already present at $b$. The other $k-J$ children each contribute a distinct new label by $t$. Write $U=D_t-D_b-(k-J)$ for all other new labels and $A$ for the new positive pairs of sum $x$ between $b$ and $t$. Then
$$
2D_t-w=(2D_{b-1}-Q_{b-1}(x))+2U-A-2J.
$$
Indeed, $w=F+2k+A$ and the first-visit identity applies to $F$. This also covers first departures, when $k=0$. Restarting instead at an earlier **record departure** from this same parent makes $J=0$ since all of its subsequent children exceed the earlier maximum.

Of the 6,622 records, 3,315 came from first visits and 3,307 from returns. In 118 returns a prior child was already seen at the first visit. In 876 cases the gap fell below its value at that first visit. The largest loss was 854 at record position 706,264. For parent 499,106 there were 4,708 newly formed positive pairs, 1,928 other new labels and one previously seen child. A literal pair recount verifies $4708+2-2(1928)=854$. Consequently a proof requiring the gap never to decrease after the first visit fails on the actual sequence. The correct target is $A+2J-2U\le2D_{b-1}-Q_{b-1}(x)-7$ at each record, then the analogous inequality with 15. [Record accounting](first_record.py) · [Results](checks.json)

Two synthetic histories keep the genuine 64-term start, every first departure exact, each repeated departure increasing by at least two, and all preceding post-seed record gaps at least 15. Omitted pairs at repeat departures cannot subsequently be restored in these examples. Both first diverge at position 66, using 47 in place of the actual 48. Later, a fresh parent 53 produces an exact record 108 with exact successor 5 in one history and an exact record 97 with exact successor 9 in the other. The full recurrence rejects both histories at position 66. [Witnesses and literal checker](repeat_controls.py)

## Round 3 · which parents could still produce 5 or 9?

On visit $k$ to a positive $y$, write its departure as $2k+R$, where $R$ counts positive pairs at sum $y$. The options for 5 are exactly $(k,R)=(1,3),(2,1)$. For 9 they are $(1,7),(2,5),(3,3),(4,1)$. The copying and positivity of the two-zero prefix, this classification on the actual recurrence, and the increase of at least two at a later visit are checked in Lean. A first child of 4 or at least 6 rules out 5 from that parent forever. A first child of 8 or at least 10 does the same for 9. [Lean file](FirstVisits.lean) · [Assurance](lean-verification.json)

Freeze $T=1{,}500{,}000$. Any subsequent visit to $y$ adds two zero pairs above the frozen $Q_T(y)$. Every $2\le y<2{,}123{,}334$ has at least four frozen pairs. The value 1 cannot return because every positive parent has at least two zero partners. This excludes every one of the **802,499** previously seen positive parents for the rest of the sequence, and also every as-yet-unseen parent below that cutoff. For an unseen large parent, $Q_T(y)$ counts positive pairs only. A future 5 on visit two requires $Q_T(y)\le1$. If the first child was 2 it requires $Q_T(y)=0$.

| Potential output | Visit of a parent unseen at $T$, with $y\ge10$ | Necessary lower bound on $y$ |
| --- | --- | ---: |
| 5 | First | 2,123,334 |
| 5 | Second | 2,123,674 |
| 5 | Second, first child 2 | 2,123,799 |
| 9 | First | 2,123,118 |
| 9 | Second | 2,123,231 |
| 9 | Third | 2,123,334 |
| 9 | Fourth | 2,123,674 |

For 9, the only *previously seen* parents still possible are 3 and 4. Parent 2 always emits an even number since there is only one 1. For 3 the departure is $2c(3)+c(2)$, allowing only $(c(3),c(2))=(2,5),(3,3)$ at emission. These require at least three distinct new parents with first children 2 or 3, since no old parent can produce either, and no one parent can produce both. For 4 the departure is $2c(4)+c(3)+\binom{c(2)}2$. The sole option is $(c(4),c(3),c(2))=(3,2,2)$. Here an additional occurrence of 3 and one of 4 must have come from distinct new parents. A second departure of 4 would have required a first departure of 2, while $c(2)$ has stayed at two. An unseen low parent 5 could enter the discussion for 9 only after 5 itself occurs. These constraints leave arbitrarily large unseen sources available. [Parent census and controls](direct_visits.py)

For exact continuation, the original million terms have multiplicities $c$. As long as new values lie in $[600000,1199999]$, two of them cannot sum to any source in that interval. If the current source is $s$, its departure is exactly $Q_{1000000}(s)+\sum_u m(u)c(s-u)$, with $m$ the later histogram including the current position and $c$ zero outside its support. The producer checked the interval at every append. The checker independently refroze the entire histogram every 8,192 positions, verified every term and checked the range needed for the local formula. The producer generated **500,000** terms and the checker recomputed each required output from previously verified terms. A third replay counted complementary pairs directly at every one of the 1,500,000 positions, using the [earlier direct checker](../round-2026-12-04/check_a399995_recurrence.cpp) with its single prefix limit changed from one million to 1,500,000. [Continuation](continuation.txt.gz) · [Producer](continue.cpp) · [Verifier](verify_tail.py)

The frozen maximum pair count at $T$ is 1,063,749 and the largest multiplicity is 10. Apply the [previous forward bound](../a399995-repeat-records/README.md#a-finite-exclusion-beyond-the-published-input) with these parameters. After $h=2038$ unknown arrivals, the upper bound on any pair count is 1,604,328, below $2D_T-15=1{,}604{,}983$. The check covers every smaller $h$ as well. This certifies the record bound through position **1,502,039**. Using four frozen pairs from 6 up to 2,123,333, the forward ceiling at $h=2869$ is 2,123,127. The term one step later is at least six by the two zero partners on arrival. This excludes 5 through **1,502,871**. The eight-pair interval ends at 2,123,117 and the analogous calculation excludes 9 through **1,502,870**. Terms past 1,500,000 in these statements are covered by inequalities. [Finite checks](checks.json)

## Round 4 · charge forced children, including at repeat visits

The synthetic failures prompted a fourth, separately reserved attempt. Fix a checkpoint $B$ containing both zeros, a common positive child $v$, and a nonempty set $Y$ of distinct positive parents which actually emit it later. Take the last of those parent positions as $B+h+1$. For $y\in Y$ let $k_y$ count occurrences of $y$ **after** $B$ through its specified departure, including that visit. Then
$$
d_y=v-Q_B(y)-2k_y\ge0
$$
counts exactly the new positive pairs at sum $y$ available before that departure. A proposed history with a negative deficit is already impossible. When $v>\max Y$, at least $r=|Y|-1$ of the first $h$ positions are forced copies of $v$. Each earlier parent is followed by that child strictly before the last parent, since the last parent cannot itself equal $v$. These copies contribute to none of the positive sums in $Y$. With $P$ as in round 1, this gives
$$
\sum_{y\in Y} d_y \le (h-r)P + \binom{h-r}{2}.
$$
For a general $v$, take $r=\max(0,|Y|-1-\mathbf 1_{v\in Y})$ to allow an earlier child at the last parent position. Put $u=h-r$, $P_v=\sum_{y>v,\,y\in Y} c_B(y-v)$. An upper bound is $uP+rP_v+\binom u2+ru\mathbf 1_{\max Y>v}+\binom r2\mathbf 1_{2v\in Y}$. Each possible pair belongs to at most one of the distinct target sums.

At checkpoint 64 the genuine parents 55, 49 and 63 are first visited at positions 76, 79 and 82. Suppose all three first emitted 104. Their deficits would be 70, 62 and 80. Each passes its individual upper bound and their total 212 passes the pooled bound 255. Two intervening positions would have to equal 104, so the sharpened capacity is **210**. This rules the assignment out. Their actual children were 45, 61 and 52. The checker also accepted all 436 genuine groups in its specified panel and rejected the altered repeat departure at position 66. [Common-child checker](common_child.py)

For the next proof attempt, fix the first record failing the seven-point bound. Use the exact first-visit balance from round 2. Constrain the parents which supplied repeated labels in the new positive pairs of sum $x$ with the common-child inequality at their actual visit times. A uniform bound on the loss $A+2J-2U$ within the first-visit margin would close 5. The obstruction at 706,264 is a genuine control for that argument. The same proof would settle 9 if it leaves 15 points at every record.

## Replay

Use ODskills `derive-structural-invariants` to keep the source, visit number and checkpoint tied to the same history. Use `run-bounded-math-round` to reserve each specific question, and `attack-mathematical-claim` with the altered histories before accepting a weaker invariant. SnakeMath recorded three initial attempts and a fourth follow-up. Its research packet admits the finite evidence. [Scope](scope.json) · [Follow-up](followup/followup-scope.json) · [Receipt](receipt.json)

Use Python 3 with NumPy and gmpy2, a C++17 compiler, and the pinned [Irvine million-term gzip](https://oeis.org/A399995/a399995_1.txt.gz). From this directory set `table` to that file. The verifiers check its SHA-256. The research index links the Ledger, erdos-code, ASA and SPRoUT methods used to keep positions, targets and histories consistent. [Companion repositories](../README.md#research-repositories) · [SnakeMath protocol](https://github.com/CheyLoveday/SnakeMath/blob/7193d3fdc544944446141f6ed0bb982537f57fef/docs/campaigns.md)

```sh
trial=$(mktemp -d)
python3 prefix.py "$table" "$trial/prefix.txt"
c++ -O3 -std=c++17 -Wall -Wextra -Werror continue.cpp -o "$trial/continue"
"$trial/continue" "$trial/prefix.txt" > "$trial/tail.txt"
gzip -dc continuation.txt.gz | cmp - "$trial/tail.txt"
python3 verify_tail.py "$table" continuation.txt.gz
python3 first_arrivals.py "$table" continuation.txt.gz > "$trial/gmp.json"
python3 first_arrivals.py "$table" continuation.txt.gz --ntt > "$trial/ntt.json"
cmp epochs.json "$trial/gmp.json" && cmp epochs.json "$trial/ntt.json"
python3 first_record.py "$table" continuation.txt.gz
python3 repeat_controls.py --table "$table"
python3 direct_visits.py "$table" --tail continuation.txt.gz
python3 common_child.py
lean +leanprover/lean4:v4.35.0 -DwarningAsError=true -o "$trial/FirstVisits.olean" FirstVisits.lean
LEAN_PATH="$trial" leanchecker +leanprover/lean4:v4.35.0 -v FirstVisits
snakemath -m attempt-Mathfile.yaml status --journal universal-attempts.sqlite
snakemath -m followup/Mathfile.yaml status --journal followup/attempts.sqlite
snakemath -m Mathfile.yaml packet verify research.zip --admissions admissions.json
```

Lean 4.35.0 checked the standalone module with warnings as errors and kernel replay. Its three copied definitions match the pinned upstream source byte for byte. The upstream project build on Lean 4.33.1 and the all-index conjecture are outside that verification. [Formal source](FirstVisits.lean) · [Verification record](lean-verification.json)
