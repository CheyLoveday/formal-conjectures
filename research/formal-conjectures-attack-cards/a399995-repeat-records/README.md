# A399995 · repeat counts at new records

**5 and 9 are excluded through index 1,002,336. The universal declaration remains open.** The first million terms give enough information to prove the next 2,336 exclusions without knowing those terms. A second computation generated them exactly. For full closure we reduced the record inequality to counting pairs among repeated occurrences, and found a class of record jumps where that count can be skipped altogether. [Pinned Lean declaration](https://github.com/google-deepmind/formal-conjectures/blob/4a79bdd806e91fa43e1c941ed45da245305c145e/FormalConjectures/OEIS/399995.lean#L114-L123) · [OEIS source and Irvine table attribution](https://github.com/oeis/oeisdata/blob/69300b2bf22e51f574b763b527edd1b8f7a8fde7/seq/A399/A399995.seq)

## What would close the conjecture

In the official one-based prefix through position $t$, write $x=a_t$, $w=a_{t+1}=Q_t(x)$, where $Q_t$ counts unordered pairs of distinct positions. Let $D_t$ count distinct **positive** values and $M_t$ be the maximum. Mark one first occurrence of every label, including zero. The other $B_t=t-D_t-1$ positions are repeats. Write $H_t(s)$ for their unordered positional pair count at sum $s$. The proof obligation is the following.

> At a record $w>M_t$ after the first 64 terms, if the seed test below misses any sum in $[M_t+1,w]$, prove
> $$K_t(x)=5D_t-2t-2H_t(x)\ \ge 28.$$

**Seed test.** For each newly exposed sum $s$, add the first-64 multiplicities of all $u>0$ with $2u<s$ and $s-u$ already present by $t$. A total of eight suffices. Each counted seed position pairs with a position carrying the larger label $s-u$. These pairs are distinct. When the test succeeds for every new sum, the jump is protected even if $K_t(x)<28$.

**Why 28 suffices.** A sum has at most $(D_t+1)/2$ pairs of two first occurrences, because distinct labels can each be used at most once. Each repeat position has at most one complementary first occurrence, including at an even midpoint. The remaining pairs are counted exactly by $H_t(x)$. Thus

$$
2w\le D_t+1+2B_t+2H_t(x)=4D_t-1-K_t(x).
$$

For $K_t(x)\ge28$ the right side is at most $4D_t-29$. Since $2w$ is even, $w\le2D_t-15$. For $M_t<s\le w$, all $D_t$ positive labels lie in $[1,s-1]$. The disjoint pairs of unequal positive labels summing to $s$ therefore include at least $D_t-\lfloor s/2\rfloor\ge8$ occupied pairs. This proves protection in the second case too.

The first 64 terms avoid both forbidden values. They have maximum 47, every $10\le s\le47$ already has eight pairs, and $a_{65}=44$. Pair counts persist. When a positive value $w$ is appended, its two zero partners add exactly two pairs of sum $w$. Thus protecting every newly exposed sum by eight preserves the induction that each subsequent term is at least ten. The extra value $a_0=0$ in Lean is outside the prefix. [Earlier seed and induction](../solution-sketches-a399995-erdos936.md)

## What happened at the records

The two counters agreed on the first–first, first–repeat and repeat–repeat partition at all 5,289 post-seed records in the million-term table. The fixed seed test protected 153 jumps, including both failures of the proposed stand-alone $K$ inequality. The **5,136 remaining jumps all had $K\ge143$**. The universal obligation above asks for 28. [All 5,289 record partitions (compressed TSV)](records.tsv.gz)

| Record position | Preceding value | Record | $D_t$ | $B_t$ | $H_t(x)$ | $K_t(x)$ | What it tests |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | --- |
| 80 | 49 | 61 | 43 | 35 | 16 | 25 | The seed covers the jump. |
| 82 | 49 | 63 | 44 | 36 | 17 | 24 | The seed covers this failure too. |
| 162 | 113 | 139 | 86 | 74 | 39 | 30 | $2H\le B$ fails. This is the minimum $K$ among all 5,283 records after 82. |
| 461 | 312 | 353 | 249 | 210 | 91 | 143 | First seed-test miss and smallest $K$ on that class. Sum 352 has seven seed-test pairs and 302 actual pairs. |

**Next proof step.** Fix the final target $s=x$ of a putative failing record and track $K_i(s)$ backwards. Each new positive label raises it by three. Revisiting $v$ lowers it by $2+2b_i(s-v)$, where $b_i(u)$ counts repeat positions before the append and is zero outside the domain. Appending that repeat creates exactly $b_i(s-v)$ new repeat pairs, including previous repeats at the midpoint. The argument must bound those losses for this *fixed* eventual source. The source generally changes at each recurrence step.

A promising constraint comes from the first visit to a parent $y$ whose successor is $v$. Its two zero pairs leave a budget of $v-2$ for positive pairs of sum $y$. In particular, at that visit, for $0<z<y-z$ one must have $c(z)c(y-z)\le v-2$, and the sum over any collection of these complementary classes obeys the same bound. Different parents feeding the same repeated value must each satisfy their own constraint at their own arrival time. Controlling these first arrivals is the unresolved step.

**Why the first arrivals matter.** Two histories agree with the official sequence through position 82, obey the exact recurrence at every repeated parent's departure, and satisfy the original bound at every previous post-seed record. Both first differ at position 83, sending the new parent 63 to 49 where the official successor is 52. Applying the exact recurrence at the end of each history produces the same record 223. Before it is appended, one history has three pairs summing to 223 and the other has seven. The two zeros then give 5 and 9 respectively. These examples refute an induction that leaves first departures unconstrained. The checker lists every pair class and the earlier failures of the stronger residual estimate in the synthetic histories. [Controls](controls.py) · [Recorded checks](checks.json)

For a positive parent $v$ on its $k$th visit, its departure is $2k+R_k$, where $R_k$ counts positive pairs summing to $v$ and depends only on smaller labels. The $R_k$ are nondecreasing. As a result departures from a fixed positive parent increase by at least two. If the last four departures are $w-6,w-4,w-2,w$ with $w>12$ after the seed, the previous three values pair with the seed's four sixes, two fours and two twos. This protects the successor of $w$. Each break of this four-departure pattern requires a strict rise of $R_k$ in one of the previous three gaps. A single rise can account for at most three broken windows. Of the measured record parents, 2,665 were on their first visit, 1,698 on their second, 690 on their third and 236 on a later visit. None had this four-departure pattern. The seed test above uses available values from any parents.

## A finite exclusion beyond the published input

Let $T=1{,}000{,}000$. For its histogram $c$, we computed every coefficient of $(\sum_j c(j)z^j)^2$, subtracted the same-position diagonal at even sums, and halved. The largest $Q_T(s)$ is 709,648 at $s=706,459$ and the largest multiplicity is 10. **Every sum from 10 to 1,415,501 already has eight pairs.** The next sum has seven. Thus at *any* future time, the first descent below ten would have to follow a first-ever visit to a value at least 1,415,502. A smaller preceding value in the protected range gains its two zero pairs at its visit. A previously visited value beyond the range would already have had a successor of at least ten, and its subsequent departures strictly increase. The first post-prefix term is 706,065.

Here is a deterministic bound for a block of $h$ future terms. All are positive, since every positive last value has both zero partners. No ordered transition between future terms can recur, by the strict increase of each parent's departures. A set of two labels therefore occupies at most $L=\lfloor(h+5)/2\rfloor$ block positions. Indeed, if they occupy $q$ positions in $r$ runs, the $q-r$ internal transitions use at most four ordered edges, and $r\le h-q+1$. For a single label at most one loop is available, giving $J=\lfloor(h+2)/2\rfloor$ as an upper bound on its count.

At a fixed target take $m$ to be its midpoint multiplicity within the block, or zero at an odd target. For two distinct complementary labels with counts $u,v$, we have $uv\le L(u+v)/4$. If $m\le L/2$, adding the midpoint gives at most $hL/4$ block pairs. If $m>L/2$, every other multiplicity is at most $L-m$, and the total is at most
$$
\frac{m(m-1)+(h-m)(L-m)}{2}.
$$
This is convex in $m$. Its value at $L/2$ is at most $hL/4$, and its other endpoint is at $J$. Adding the old–old pairs and at most $10h$ old–new pairs gives a uniform upper bound for every $Q_{T+h}(s)$,
$$
709648+10h+\max\!\left(\left\lfloor hL/4\right\rfloor,
\left\lfloor(J(J-1)+(h-J)(L-J))/2\right\rfloor\right).
$$

For every $0\le h\le2334$ this ceiling is below 1,415,502. At 2,334 it is 1,415,099. Thus through position $T+2335$ every new term stays within the upper limit. Starting with $a_{T+1}=706065$, each such term has at least eight old representations and adds its two zero partners on arrival. Its successor is at least ten, including the term at **$T+2336$**. Direct continuation over those 2,336 terms gave minimum 702,633, maximum 710,883 and last value 707,693. [Exact continuation (compressed term table)](continuation.txt.gz)

The analytic ceiling at $h=2335$ exceeds the range it can certify.

## ODskills and SnakeMath replay

Use ODskills `derive-structural-invariants` on the displayed $K$ update and the first-arrival constraint, and `attack-mathematical-claim` on both index-83 alterations. Seek a proof on the official orbit, an actual record missing the seed test with $K<28$, or an actual 5 or 9. A failure of the sufficient record test calls for inspecting the true pairs at that record. SnakeMath reserved the universal attempt before its recorded arithmetic, and its separate finite campaign admits the checked bounded results. The Lean declaration remains open and this round has no Lean proof.

From this directory, set `table` to Irvine's gzip (SHA-256 in [scope.json](scope.json)). The commands use Python with NumPy and a C++17 compiler. The previous [direct recurrence checker](../round-2026-12-04/check_a399995_recurrence.cpp) was also rerun on every row. [Irvine table](https://oeis.org/A399995/a399995_1.txt.gz)

```sh
trial=$(mktemp -d)
c++ -std=c++17 -O3 records.cpp -o "$trial/records"
gzip -dc "$table" | "$trial/records" > "$trial/records.tsv"
python3 check_panel.py "$table" "$trial/records.tsv"
python3 controls.py
python3 shield.py "$table"
python3 replay_tail.py "$table" "$trial/continuation.txt"
snakemath -m attempt-Mathfile.yaml status --journal universal-attempts.sqlite
snakemath -m Mathfile.yaml assess --admissions admissions.json
snakemath -m Mathfile.yaml packet verify research.zip --admissions admissions.json
```

The record producer splits unordered pairs by the first occurrences of labels. The checker independently convolves the support, residual and full histograms with ordered products. For the full-prefix computation, integer squaring with nonoverlapping coefficient digits and a number-theoretic transform modulo 998244353 agree on the frontier and maximum. The coefficient bound $\sum c^2=2{,}416{,}972$ excludes modular wrap. The direct continuation counts old–old, old–new and new–new pairs separately. [Verification receipt](receipt.json)
